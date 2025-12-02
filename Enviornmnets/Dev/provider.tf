terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.38.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "aks_rg"
    storage_account_name = "rahulstg5"
    container_name       = "hello"
    key                  = "sonar2.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
  subscription_id = "5dee59ab-4bc8-478e-95ed-f37ed6e49308"
}
