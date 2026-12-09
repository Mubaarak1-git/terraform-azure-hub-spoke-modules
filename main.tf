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

module "hub_to_spoke1" {
  source = "./modules/peering"

  peering_name        = "hub-to-spoke1"
  resource_group_name = module.resource_group.resource_group_name

  hub_vnet_name = module.hub_network.vnet_name
  remote_vnet_id = module.spoke1_network.vnet_id
}
module "spoke1_to_hub" {
  source = "./modules/peering"

  peering_name        = "spoke1-to-hub"
  resource_group_name = module.resource_group.resource_group_name

  hub_vnet_name = module.spoke1_network.vnet_name
  remote_vnet_id = module.hub_network.vnet_id
}
module "hub_to_spoke2" {
  source = "./modules/peering"

  peering_name        = "hub-to-spoke2"
  resource_group_name = module.resource_group.resource_group_name

  hub_vnet_name = module.hub_network.vnet_name
  remote_vnet_id = module.spoke2_network.vnet_id
}
module "spoke2_to_hub" {
  source = "./modules/peering"

  peering_name        = "spoke2-to-hub"
  resource_group_name = module.resource_group.resource_group_name

  hub_vnet_name = module.spoke2_network.vnet_name
  remote_vnet_id = module.hub_network.vnet_id
}

module "spoke1_nsg" {
  source = "./modules/nsg"

  nsg_name            = "spoke1-nsg"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  tags = var.tags

  security_rules = [
    {
      name                       = "Allow-RDP"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "3389"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
}

module "spoke2_nsg" {
  source = "./modules/nsg"

  nsg_name            = "spoke2-nsg"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  tags = var.tags

  security_rules = [
    {
      name                       = "Allow-SSH"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]
}

module "spoke1_route_table" {
  source = "./modules/route-table"

  route_table_name    = "spoke1-rt"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  disable_bgp_route_propagation = false

  tags = var.tags

  routes = [
  {
    name                   = "default-route"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = module.firewall.firewall_private_ip
  }
]
}

module "spoke2_route_table" {
  source = "./modules/route-table"

  route_table_name    = "spoke2-rt"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  disable_bgp_route_propagation = false

  tags = var.tags

  routes = [
  {
    name                   = "default-route"
    address_prefix         = "0.0.0.0/0"
    next_hop_type          = "VirtualAppliance"
    next_hop_in_ip_address = module.firewall.firewall_private_ip
  }
]
}

module "firewall" {
  source = "./modules/firewall"

  firewall_name       = "hub-firewall"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  firewall_subnet_id = module.hub_network.subnet_id

  sku_name = "AZFW_VNet"
  sku_tier = "Standard"

  tags = var.tags
}

module "bastion" {
  source = "./modules/bastion"

  bastion_name        = "hub-bastion"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  bastion_subnet_id = module.hub_network.subnet_id

  sku = "Standard"

  tags = var.tags
}

module "storage" {
  source = "./modules/storage"

  storage_account_name = "hubspokestorage001"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  account_tier             = "Standard"
  account_replication_type = "LRS"

  container_name = "project-data"

  tags = var.tags
}

module "windows_vm" {
  source = "./modules/windows-vm"

  vm_name             = "win-vm01"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  subnet_id = module.spoke1_network.subnet_id

  vm_size = "Standard_B2s"

  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = var.tags
}

module "linux_vm" {
  source = "./modules/linux-vm"

  vm_name             = "linux-vm01"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  subnet_id = module.spoke2_network.subnet_id

  vm_size = "Standard_B2s"

  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = var.tags
}
