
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


############## Prod Web NSG creation #############
module "prod_web_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-prod-web-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-HTTP-From-OnPrem"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.251.1.0/24"
    },
    {
      name                       = "Allow-HTTPS-From-OnPrem"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.251.1.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Production-Web"
  }
}

############# NSG Association ###########

resource "azurerm_subnet_network_security_group_association" "prod_web" {
  subnet_id                 = module.prod_web_subnet.subnet_id
  network_security_group_id = module.prod_web_nsg.nsg_id
}

############## Prod App NSG creation #############

module "prod_app_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-prod-app-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-App-From-Prod-Web"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "8080"
      source_address_prefix      = "10.251.1.0/24"
      destination_address_prefix = "10.251.2.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Production-App"
  }
}


############# Prod App NSG Association ###########

resource "azurerm_subnet_network_security_group_association" "prod_app" {
  subnet_id                 = module.prod_app_subnet.subnet_id
  network_security_group_id = module.prod_app_nsg.nsg_id
}

############## Prod DB NSG creation #############

module "prod_db_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-prod-db-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-DB-From-Prod-App"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "1433"
      source_address_prefix      = "10.251.2.0/24"
      destination_address_prefix = "10.251.3.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Production-Database"
  }
}

############# Prod DB NSG Association ###########

resource "azurerm_subnet_network_security_group_association" "prod_db" {
  subnet_id                 = module.prod_db_subnet.subnet_id
  network_security_group_id = module.prod_db_nsg.nsg_id
}

############## Dev Web NSG creation #############

module "dev_web_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-dev-web-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-HTTP-From-OnPrem"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.252.1.0/24"
    },
    {
      name                       = "Allow-HTTPS-From-OnPrem"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "192.168.8.0/24"
      destination_address_prefix = "10.252.1.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Development-Web"
  }
}

############# Dev Web NSG Association ###########

resource "azurerm_subnet_network_security_group_association" "dev_web" {
  subnet_id                 = module.dev_web_subnet.subnet_id
  network_security_group_id = module.dev_web_nsg.nsg_id
}

############## Dev App NSG creation #############

module "dev_app_nsg" {
  source = "../../modules/nsg"

  nsg_name            = "nsg-dev-app-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  security_rules = [
    {
      name                       = "Allow-App-From-Dev-Web"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "8080"
      source_address_prefix      = "10.252.1.0/24"
      destination_address_prefix = "10.252.2.0/24"
    }
  ]

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkRole = "Development-App"
  }
}

############# Dev App NSG Association ###########

resource "azurerm_subnet_network_security_group_association" "dev_app" {
  subnet_id                 = module.dev_app_subnet.subnet_id
  network_security_group_id = module.dev_app_nsg.nsg_id
}
