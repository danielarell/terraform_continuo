variable "resource_group_name" {
  type        = string
  description = "Nombre del grupo de recursos"
}

variable "location" {
  type        = string
  description = "Región de Azure"
  default     = "westus"
}

variable "app_service_plan" {
  type        = string
  description = "Nombre del App Service Plan"
}

variable "app_name" {
  type        = string
  description = "Nombre de la Web App"
}

variable "DB_USER" {
  type = string
}

variable "DB_NAME" {
  type      = string
  sensitive = true
}

variable "DB_PASSWORD" {
  type      = string
  sensitive = true
}

variable "TOKEN_KEY" {
  type      = string
  sensitive = true
}

variable "client_secret" {
  type = string
}