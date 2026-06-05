terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.73.0"
    }
    /*azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.8.0"
    }*/
  }
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}
