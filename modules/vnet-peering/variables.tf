
variable "peering_name" {
  description = "Name of the VNet peering"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group of the source VNet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the source VNet"
  type        = string
}

variable "remote_virtual_network_id" {
  description = "Resource ID of the remote VNet"
  type        = string
}

variable "allow_virtual_network_access" {
  description = "Allow traffic between the peered VNets"
  type        = bool
  default     = true
}

variable "allow_forwarded_traffic" {
  description = "Allow forwarded traffic from the remote VNet"
  type        = bool
  default     = false
}

variable "allow_gateway_transit" {
  description = "Allow the source VNet to offer gateway transit"
  type        = bool
  default     = false
}

variable "use_remote_gateways" {
  description = "Use the remote VNet gateway"
  type        = bool
  default     = false
}

