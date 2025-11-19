output "web_app_url" {
  value       = azurerm_linux_web_app.web_app.default_hostname
  description = "URL pública de la Web App"
}