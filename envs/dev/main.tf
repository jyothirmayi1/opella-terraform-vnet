provider "azurerm" {
  features {}
  subscription_id = "08d70908-f1ce-495e-a8eb-bfa0ebdd28fb"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-dev-eastus"
  location = "eastus"
}

module "vnet" {
  source              = "../../modules/vnet"
  vnet_name           = "vnet-dev-eastus"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.0.0.0/16"]
  private_subnets     = { app = "10.0.1.0/24" }
  public_subnets      = { web = "10.0.2.0/24" }

 
  tags = {
    env   = "dev"
    owner = "jyothi"
  }
}

resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

 resource "azurerm_storage_account" "sa" {
  name                     = "stg${random_integer.suffix.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

}



