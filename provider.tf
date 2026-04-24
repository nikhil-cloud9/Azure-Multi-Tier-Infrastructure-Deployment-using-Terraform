terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"

    }
  }
  # backend "azurerm" {
  #   resource_group_name  = "killer"
  #   storage_account_name = "maxkiller456987"
  #   container_name       = "police"
  #   key                  = "tfstate2"

  # }

}
provider "azurerm" {
  features {}
}




