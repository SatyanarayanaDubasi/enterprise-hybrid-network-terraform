
########## Hub Management NSG ##########

module "hub_management_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-hub-management-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-RDP-From-OnPrem"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "3389"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.250.2.0/24"
    },
    {
      name                       = "Allow-SSH-For-Testing"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.250.2.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Hub-Management"
  }
}

########## Management Subnet NSG Association ##########

resource "azurerm_subnet_network_security_group_association" "hub_management" {
  subnet_id                 = module.hub_management_subnet.subnet_id
  network_security_group_id = module.hub_management_nsg.nsg_id
}