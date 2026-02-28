variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tenant_id" {
  type      = string
  sensitive = true
}

variable "admin_object_id" {
  type        = string
  description = "Object ID of the SP or user that needs admin access (e.g. the pipeline SP)"
}

variable "log_analytics_workspace_id" {
  type    = string
  default = ""
}

variable "allowed_ips" {
  type    = list(string)
  default = []
}

variable "allowed_subnet_ids" {
  type    = list(string)
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
