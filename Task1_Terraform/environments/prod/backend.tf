terraform {
  required_version = ">= 1.7.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  backend "azurerm" {
    resource_group_name  = "Delphi-UAE"
    storage_account_name = "delphistrg0123"
    container_name       = "tfcont"
    key                  = "prod/infrastructure.tfcont"
  }
}
