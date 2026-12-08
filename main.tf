module "resource_group" {
  source = "./modules/resource-group"

  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.tags
}

module "hub_network" {
  source = "./modules/network"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vnet_name       = "hub-vnet"
  address_space   = ["10.0.0.0/16"]

  subnet_name     = "AzureFirewallSubnet"
  subnet_prefixes = ["10.0.1.0/24"]

  tags = var.tags
}

module "spoke1_network" {
  source = "./modules/network"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vnet_name       = "spoke1-vnet"
  address_space   = ["10.1.0.0/16"]

  subnet_name     = "workload-subnet"
  subnet_prefixes = ["10.1.1.0/24"]

  tags = var.tags
}

module "spoke2_network" {
  source = "./modules/network"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vnet_name       = "spoke2-vnet"
  address_space   = ["10.2.0.0/16"]

  subnet_name     = "workload-subnet"
  subnet_prefixes = ["10.2.1.0/24"]

  tags = var.tags
}
