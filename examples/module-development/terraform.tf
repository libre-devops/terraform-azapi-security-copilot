terraform {
  #Use the latest by default, uncomment below to pin or use hcl.lck
  required_providers {
    azapi = {
      source = "Azure/azapi"
    }
    azurerm = {
      source = "hashicorp/azurerm"
    }
  }
  backend "azurerm" {
  }
}
