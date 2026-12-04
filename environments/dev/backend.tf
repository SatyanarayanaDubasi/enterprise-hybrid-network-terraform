terraform {
  backend "azurerm" {
    resource_group_name  = "rg-hybrid-tfstate"
    storage_account_name = "sthybridtfstate2026"
    container_name       = "tfstate"
    key                  = "enterprise-hybrid-network.tfstate"

    use_azuread_auth = true
  }
}