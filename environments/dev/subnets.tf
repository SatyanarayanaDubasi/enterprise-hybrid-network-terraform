
########## Production Spoke - Web Subnet ##########

module "prod_web_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "WebSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.prod_spoke_vnet.vnet_name
  address_prefixes     = ["10.251.1.0/24"]
}

########## Production Spoke - App Subnet ##########

module "prod_app_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "AppSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.prod_spoke_vnet.vnet_name
  address_prefixes     = ["10.251.2.0/24"]
}

########## Production Spoke - DB Subnet ##########

module "prod_db_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "DBSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.prod_spoke_vnet.vnet_name
  address_prefixes     = ["10.251.3.0/24"]
}

########## Development Spoke - Web Subnet ##########

module "dev_web_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "WebSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.dev_spoke_vnet.vnet_name
  address_prefixes     = ["10.252.1.0/24"]
}

########## Development Spoke - App Subnet ##########

module "dev_app_subnet" {
  source = "../../modules/subnet"

  subnet_name          = "AppSubnet"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = module.dev_spoke_vnet.vnet_name
  address_prefixes     = ["10.252.2.0/24"]
}
