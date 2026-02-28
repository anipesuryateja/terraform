variable "location" {
  type    = string
  default = "uaenorth"
}

variable "env" {
  type    = string
  default = "prod"
}

variable "project" {
  type    = string
  default = "delphi"
}

variable "resource_group_name" {
  type = string
}

# ACR
variable "acr_name" {
  type        = string
  description = "Must be globally unique, alphanumeric, 5-50 chars"
}

# Key Vault
variable "keyvault_name" {
  type        = string
  description = "Must be globally unique, 3-24 chars"
}

# AKS
variable "aks_cluster_name" {
  type = string
}

variable "kubernetes_version" {
  type    = string
  default = "1.29"
}

variable "aks_node_vm_size" {
  type    = string
  default = "Standard_D4s_v3"
}

variable "aks_node_count" {
  type    = number
  default = 3
}

variable "aks_node_min_count" {
  type    = number
  default = 2
}

variable "aks_node_max_count" {
  type    = number
  default = 10
}

# App Service
variable "app_service_name" {
  type = string
}

variable "app_service_sku" {
  type    = string
  default = "P1v3"
}

variable "dotnet_version" {
  type    = string
  default = "8.0"
}
