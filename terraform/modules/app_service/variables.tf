variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "service_plan_name" {
  type = string
}

variable "web_app_name" {
  type = string
}

variable "sku_name" {
  type    = string
  default = "F1"

  validation {
    condition     = var.sku_name == "F1"
    error_message = "Only F1 is allowed for this learning project."
  }
}