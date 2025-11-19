resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_service_plan" "app_service_plan" {
  name                = var.app_service_plan
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "web_app" {
  name                = var.app_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  service_plan_id     = azurerm_service_plan.app_service_plan.id

  site_config {
    application_stack {
      node_version = "18-lts"
    }
  }

  https_only = true

  app_settings = {
    NODE_ENV = "production"
    DB_USER = var.DB_USER
    DB_NAME = var.DB_NAME
    DB_PASSWORD = var.DB_PASSWORD
    TOKEN_KEY = var.TOKEN_KEY
  }
}

# resource "azurerm_app_service_source_control" "github_deploy" {
#   app_id                 = azurerm_linux_web_app.web_app.id
#   repo_url               = var.github_repo_url
#   branch                 = "main"
#   use_manual_integration = true
# }
