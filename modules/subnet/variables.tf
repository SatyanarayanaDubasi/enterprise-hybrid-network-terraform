variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the VNet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the parent virutal network"
  type        = string
}

variable "address_prefixes" {
  description = "Subnet address prefixes"
  type        = list(string)
}