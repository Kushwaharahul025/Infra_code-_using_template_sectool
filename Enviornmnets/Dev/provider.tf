terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.38.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rahulrg"
    storage_account_name = "rahulstg"
    container_name       = "hello"
    key                  = "new.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "a201d6ce-420d-42ed-93d7-34c69de03add"
}