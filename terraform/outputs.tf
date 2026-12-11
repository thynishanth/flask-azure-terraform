output "web_app_url" {
  description = "Public URL of the Flask application"
  value       = "https://${azurerm_linux_web_app.app.default_hostname}"
}

output "web_app_name" {
  description = "Azure Web App name"
  value       = azurerm_linux_web_app.app.name
}

output "service_plan_id" {
  description = "Azure App Service Plan ID"
  value       = azurerm_service_plan.plan.id
}