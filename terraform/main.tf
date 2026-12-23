resource "azurerm_resource_group" "rg" {
  name     = local.resource_group_name
  location = var.location

  tags = local.common_tags
}

module "app_service" {
  source = "./modules/app_service"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_name   = local.service_plan_name
  web_app_name        = "flask-terraform-learning-app"
  sku_name            = var.sku_name
}