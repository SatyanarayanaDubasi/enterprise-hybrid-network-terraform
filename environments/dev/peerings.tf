
# Hub to Prod
module "hub_to_prod_peering" {
  source = "../../modules/vnet-peering"

  peering_name              = "peer-hub-to-prod"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.hub_vnet.vnet_name
  remote_virtual_network_id = module.prod_spoke_vnet.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false
}

# Prod to Hub
module "prod_to_hub_peering" {
  source = "../../modules/vnet-peering"

  peering_name              = "peer-prod-to-hub"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.prod_spoke_vnet.vnet_name
  remote_virtual_network_id = module.hub_vnet.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false

  depends_on = [module.hub_to_prod_peering]
}

# Hub to Dev
module "hub_to_dev_peering" {
  source = "../../modules/vnet-peering"

  peering_name              = "peer-hub-to-dev"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.hub_vnet.vnet_name
  remote_virtual_network_id = module.dev_spoke_vnet.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false

  depends_on = [module.prod_to_hub_peering]
}

# Dev to Hub
module "dev_to_hub_peering" {
  source = "../../modules/vnet-peering"

  peering_name              = "peer-dev-to-hub"
  resource_group_name       = azurerm_resource_group.main.name
  virtual_network_name      = module.dev_spoke_vnet.vnet_name
  remote_virtual_network_id = module.hub_vnet.vnet_id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = false
  allow_gateway_transit        = false
  use_remote_gateways          = false

  depends_on = [module.hub_to_dev_peering]
}
