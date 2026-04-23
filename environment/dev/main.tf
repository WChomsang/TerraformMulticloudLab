# Main configuration for dev environment
terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

# Resource group
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

# Virtual network
module "network" {
  source              = "../../modules/network"
  vnet_name           = "vnet-dev"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = var.tags
  subnets = [
    {
      name           = "subnet-dev-1"
      address_prefix = "10.0.1.0/24"
    },
    {
      name           = "subnet-dev-2"
      address_prefix = "10.0.2.0/24"
    }
  ]
}
