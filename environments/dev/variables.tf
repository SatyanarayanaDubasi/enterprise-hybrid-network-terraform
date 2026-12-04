variable "location" {
  description = "Azure region for deployment"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the infrastructure resoure group"
  type        = string
}