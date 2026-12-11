resource "azurerm_resource_group" "rg" {
  name     = "rg-flask-dev"
  location = "Central India"

  tags = {
    environment = "dev"
    project     = "flask-terraform"
    managed_by  = "terraform"
  }
}

resource "azurerm_service_plan" "plan" {
  name                = "asp-flask-dev"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  os_type  = "Linux"
  sku_name = "F1"
}


resource "azurerm_linux_web_app" "app" {
  name                = "flask-terraform-learning-app"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_service_plan.plan.location
  service_plan_id     = azurerm_service_plan.plan.id

  https_only = true

  site_config {
    always_on = false

    application_stack {
      python_version = "3.12"
    }

    app_command_line = "gunicorn --bind=0.0.0.0:8000 app:app"
  }

  app_settings = {
    SCM_DO_BUILD_DURING_DEPLOYMENT = "true"
  }
}
