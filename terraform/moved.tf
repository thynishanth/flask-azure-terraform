moved {
  from = azurerm_service_plan.plan
  to   = module.app_service.azurerm_service_plan.plan
}

moved {
  from = azurerm_linux_web_app.app
  to   = module.app_service.azurerm_linux_web_app.app
}