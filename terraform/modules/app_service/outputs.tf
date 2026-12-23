output "web_app_url" {
  value = "https://${azurerm_linux_web_app.app.default_hostname}"
}

output "web_app_name" {
  value = azurerm_linux_web_app.app.name
}

output "service_plan_id" {
  value = azurerm_service_plan.plan.id
}