resource "azurerm_kubernetes_cluster" "this" {
  name                = var.cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.cluster_name
  kubernetes_version  = var.kubernetes_version

  default_node_pool {
    name                        = "system"
    vm_size                     = var.default_node_vm_size
    node_count                  = var.default_node_count
    enable_auto_scaling         = true
    min_count                   = var.default_node_min_count
    max_count                   = var.default_node_max_count
    os_disk_size_gb             = 100
    os_disk_type                = "Managed"
    type                        = "VirtualMachineScaleSets"
    only_critical_addons_enabled = false

    node_labels = {
      "nodepool-type" = "system"
      "environment"   = "production"
    }

    tags = var.tags
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin     = "azure"
    network_policy     = "calico"
    load_balancer_sku  = "standard"
    outbound_type      = "loadBalancer"
    service_cidr       = "10.100.0.0/16"
    dns_service_ip     = "10.100.0.10"
  }

  oms_agent {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }

  key_vault_secrets_provider {
    secret_rotation_enabled  = true
    secret_rotation_interval = "2m"
  }

  azure_policy_enabled             = true
  role_based_access_control_enabled = true

  maintenance_window {
    allowed {
      day   = "Saturday"
      hours = [1, 2, 3]
    }
  }

  tags = var.tags
}

# Let AKS pull images from ACR without any imagePullSecrets
resource "azurerm_role_assignment" "aks_acr_pull" {
  principal_id         = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
  role_definition_name = "AcrPull"
  scope                = var.acr_id
}
