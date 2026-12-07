
variable "route_table_name" {
  description = "Name of the Azure route table"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the route table"
  type        = string
}

variable "bgp_route_propagation_enabled" {
  description = "Enable propagation of routes learned through BGP"
  type        = bool
  default     = true
}

variable "routes" {
  description = "Custom routes to add to the route table"

  type = list(object({
    name                   = string
    address_prefix         = string
    next_hop_type          = string
    next_hop_in_ip_address = optional(string)
  }))

  default = []
}

variable "tags" {
  description = "Tags assigned to the route table"
  type        = map(string)
  default     = {}
}