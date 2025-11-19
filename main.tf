# Terraform configuration block specifying required providers
terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.26.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
  required_version = ">= 1.1.0"
}

provider "azurerm" {
  subscription_id = "aa6e4130-b042-4fb9-a5ba-2439136ad53f"
  client_id       = "3baa045d-31e1-4e71-a507-b904358c06ef"
  client_secret = var.client_secret
  tenant_id       = "6f0348f2-e498-45c9-84f4-c6d81dcffdfe"

  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}

# Llamada al módulo web_app
module "web_app" {
  source              = "./modules/web_app"
  resource_group_name = var.resource_group_name
  location            = var.location
  app_service_plan    = var.app_service_plan
  app_name            = var.app_name

  DB_USER     = var.DB_USER
  DB_NAME     = var.DB_NAME
  DB_PASSWORD = var.DB_PASSWORD
  TOKEN_KEY   = var.TOKEN_KEY
}