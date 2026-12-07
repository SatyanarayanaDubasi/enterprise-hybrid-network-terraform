
output "route_table_id" {
  description = "ID of the route table"
  value       = azurerm_route_table.this.id
}

output "route_table_name" {
  description = "Name of the route table"
  value       = azurerm_route_table.this.name
}

output "route_ids" {
  description = "IDs of the routes created in the route table"
  value       = { for name, route in azurerm_route.this : name => route.id }
}