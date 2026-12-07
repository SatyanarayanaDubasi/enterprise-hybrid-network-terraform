
module "prod_route_table" {
  source = "../../modules/route-table"

  route_table_name    = "rt-prod-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  bgp_route_propagation_enabled = true

  routes = []

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


resource "azurerm_subnet_route_table_association" "prod_web" {
  subnet_id      = module.prod_web_subnet.subnet_id
  route_table_id = module.prod_route_table.route_table_id
}

resource "azurerm_subnet_route_table_association" "prod_app" {
  subnet_id      = module.prod_app_subnet.subnet_id
  route_table_id = module.prod_route_table.route_table_id
}

resource "azurerm_subnet_route_table_association" "prod_db" {
  subnet_id      = module.prod_db_subnet.subnet_id
  route_table_id = module.prod_route_table.route_table_id
}


# Dev Route Table
module "dev_route_table" {
  source = "../../modules/route-table"

  route_table_name    = "rt-dev-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name

  bgp_route_propagation_enabled = true

  routes = []

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Associate Dev Web subnet
resource "azurerm_subnet_route_table_association" "dev_web" {
  subnet_id      = module.dev_web_subnet.subnet_id
  route_table_id = module.dev_route_table.route_table_id
}

# Associate Dev App subnet
resource "azurerm_subnet_route_table_association" "dev_app" {
  subnet_id      = module.dev_app_subnet.subnet_id
  route_table_id = module.dev_route_table.route_table_id
}
