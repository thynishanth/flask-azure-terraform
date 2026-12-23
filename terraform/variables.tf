variable "sku_name" {
  description = "The SKU name for the Azure App Service Plan."
  type        = string
  default     = "F1"
}

variable "environment" {
  description = "The environment for the resource group."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "The location for the resource group."
  type        = string
  default     = "Central India"
}