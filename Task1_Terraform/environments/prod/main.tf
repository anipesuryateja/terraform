provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = false
      recover_soft_deleted_key_vaults = true
    }
  }
}

data "azurerm_client_config" "current" {}

# ---------------------------------------------------------------------------
# Resource group
# ---------------------------------------------------------------------------

resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# Log Analytics — shared by AKS monitoring and Key Vault diagnostics
# ---------------------------------------------------------------------------

resource "azurerm_log_analytics_workspace" "main" {
  name                = "law-${var.env}-${var.project}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = local.common_tags
}

# ---------------------------------------------------------------------------
# Modules
# ---------------------------------------------------------------------------

module "acr" {
  source = "../../modules/acr"

  name                = var.acr_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  tags                = local.common_tags
}

module "keyvault" {
  source = "../../modules/keyvault"

  name                        = var.keyvault_name
  resource_group_name         = azurerm_resource_group.main.name
  location                    = azurerm_resource_group.main.location
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  admin_object_id             = data.azurerm_client_config.current.object_id
  log_analytics_workspace_id  = azurerm_log_analytics_workspace.main.id
  tags                        = local.common_tags
}

module "aks" {
  source = "../../modules/aks"

  cluster_name                = var.aks_cluster_name
  resource_group_name         = azurerm_resource_group.main.name
  location                    = azurerm_resource_group.main.location
  kubernetes_version          = var.kubernetes_version
  default_node_vm_size        = var.aks_node_vm_size
  default_node_count          = var.aks_node_count
  default_node_min_count      = var.aks_node_min_count
  default_node_max_count      = var.aks_node_max_count
  acr_id                      = module.acr.acr_id
  log_analytics_workspace_id  = azurerm_log_analytics_workspace.main.id
  tags                        = local.common_tags
}

module "appservice" {
  source = "../../modules/appservice"

  name                = var.app_service_name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku_name            = var.app_service_sku
  dotnet_version      = var.dotnet_version
  keyvault_id         = module.keyvault.keyvault_id
  keyvault_uri        = module.keyvault.keyvault_uri
  tags                = local.common_tags
}

# Grant App Service managed identity access to Key Vault
resource "azurerm_key_vault_access_policy" "appservice" {
  key_vault_id = module.keyvault.keyvault_id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = module.appservice.principal_id

  secret_permissions = ["Get", "List"]
}

# ---------------------------------------------------------------------------
# Locals
# ---------------------------------------------------------------------------

locals {
  common_tags = {
    environment = var.env
    project     = var.project
    managed_by  = "terraform"
    region      = var.location
  }
}
