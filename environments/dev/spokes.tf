########## Production Spoke VNet ##########

module "prod_spoke_vnet" {
  source = "../../modules/virtual-network"

  vnet_name           = "vnet-prod-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.251.0.0/16"]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Production-Spoke"
  }
}

########## Development Spoke VNet ##########

module "dev_spoke_vnet" {
  source = "../../modules/virtual-network"

  vnet_name           = "vnet-dev-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.252.0.0/16"]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Development-Spoke"
  }
}