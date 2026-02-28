output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "aks_cluster_name" {
  value = module.aks.cluster_name
}

output "aks_kube_config" {
  value     = module.aks.kube_config_raw
  sensitive = true
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "keyvault_uri" {
  value = module.keyvault.keyvault_uri
}

output "app_service_hostname" {
  value = module.appservice.default_hostname
}

output "log_analytics_id" {
  value = azurerm_log_analytics_workspace.main.id
}
