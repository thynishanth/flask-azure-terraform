resource "azurerm_user_assigned_identity" "flask_identity" {
  name                = "github-flask-deploy"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  lifecycle {
    prevent_destroy = true
  }
}