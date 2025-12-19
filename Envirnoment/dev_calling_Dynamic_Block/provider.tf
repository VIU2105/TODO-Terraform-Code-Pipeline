terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.49.0"
    }
  }
  # this resource has to be created before deploying Infra
  # always remember that we have defining the backend in pipeline which will overwrite the backend block of backend in provider.tf while running from ADO
  backend "azurerm" {
  resource_group_name  = "stg-rg1"
    storage_account_name = "likuhanvinbeni"
    container_name       = "terraform-tfstate"
    key                  = "terraform.tfstate"
  }
}


provider "azurerm" {
  features {}
  subscription_id = "6dbc33a2-5da4-4090-8ac2-b8dde7d2a834"

}