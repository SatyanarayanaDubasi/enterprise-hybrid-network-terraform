variable "vnet_name" {
  description = "Name of the azure Virtual Network"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the Virtual Network"
  type        = string
}

variable "address_space" {
  description = "Address sapce of the Virtual Network"
  type        = list(string)
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}