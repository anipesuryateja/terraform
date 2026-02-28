variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sku_name" {
  type    = string
  default = "P1v3"
}

variable "dotnet_version" {
  type    = string
  default = "8.0"
}

variable "keyvault_id" {
  type = string
}

variable "keyvault_uri" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
