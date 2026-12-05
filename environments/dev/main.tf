
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "hub_vnet" {
  source = "../../modules/virtual-network"

  vnet_name           = "vnet-hub-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.250.0.0/16"]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Hub"
  }
}

########## Gateway Subnet ##########

module "hub_gateway_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.hub_vnet.vnet_name
  address_prefixes     = ["10.250.0.0/27"]
}

########## Azure Bastion Subnet ##########

module "hub_bastion_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "AzureBastionSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.hub_vnet.vnet_name
  address_prefixes     = ["10.250.1.0/26"]
}

########## Management Subnet ##########

module "hub_management_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "ManagementSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.hub_vnet.vnet_name
  address_prefixes     = ["10.250.2.0/24"]
}