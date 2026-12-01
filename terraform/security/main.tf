
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.2"
    }
  }

  required_version = ">= 1.1.0"
}

provider "azurerm" {
  features {}
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "security" {
  name     = "UserHub-Security"
  location = "westus"

  tags = {
    project     = "UserHub"
    environment = "Learning"
    managed_by  = "Terraform"
  }
}

resource "azurerm_key_vault" "userhub" {
  name                = "userhub-secrets-ibmax001"
  location            = azurerm_resource_group.security.location
  resource_group_name = azurerm_resource_group.security.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  enable_rbac_authorization  = true
  soft_delete_retention_days = 7
  purge_protection_enabled   = true

  tags = {
    project     = "UserHub"
    environment = "Learning"
    managed_by  = "Terraform"
  }
}
