location            = "uaenorth"
env                 = "prod"
project             = "delphi-app-01"
resource_group_name = "Delphi-UAE"

acr_name            = "acrdelphiprod001"
keyvault_name       = "kv-delphi-prod"
aks_cluster_name    = "aks-delphi-prod"
app_service_name    = "app-delphi-prod"

kubernetes_version  = "1.29"
aks_node_vm_size    = "Standard_D4s_v3"
aks_node_count      = 3
aks_node_min_count  = 2
aks_node_max_count  = 10

app_service_sku     = "P1v3"
dotnet_version      = "8.0"
