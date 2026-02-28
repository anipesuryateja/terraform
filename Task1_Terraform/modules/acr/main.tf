resource "azurerm_container_registry" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "Premium"

  # admin account disabled — use managed identity or service principal
  admin_enabled = false

  public_network_access_enabled = false

  trust_policy {
    enabled = true
  }

  retention_policy {
    enabled = true
    days    = 30
  }

  network_rule_set {
    default_action = "Deny"
  }

  tags = var.tags
}
