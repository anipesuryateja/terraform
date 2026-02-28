variable "cluster_name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "kubernetes_version" {
  type    = string
  default = "1.29"
}

variable "default_node_vm_size" {
  type    = string
  default = "Standard_D4s_v3"
}

variable "default_node_count" {
  type    = number
  default = 3
}

variable "default_node_min_count" {
  type    = number
  default = 2
}

variable "default_node_max_count" {
  type    = number
  default = 10
}

variable "acr_id" {
  type = string
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
