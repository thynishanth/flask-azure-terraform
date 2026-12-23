locals {
  resource_group_name = "rg-flask-${var.environment}"
  service_plan_name   = "asp-flask-${var.environment}"

  common_tags = {
    environment = var.environment
    project     = "flask-terraform"
    managed_by  = "terraform"
  }
}