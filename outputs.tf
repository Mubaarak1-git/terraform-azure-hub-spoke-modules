output "resource_group_name" {
  description = "Resource Group Name"
  value       = module.resource_group.resource_group_name
}

output "hub_vnet_id" {
  description = "Hub Virtual Network ID"
  value       = module.hub_network.vnet_id
}

output "spoke1_vnet_id" {
  description = "Spoke1 Virtual Network ID"
  value       = module.spoke1_network.vnet_id
}

output "spoke2_vnet_id" {
  description = "Spoke2 Virtual Network ID"
  value       = module.spoke2_network.vnet_id
}

output "firewall_private_ip" {
  description = "Azure Firewall Private IP"
  value       = module.firewall.firewall_private_ip
}

output "storage_account_name" {
  description = "Storage Account Name"
  value       = module.storage.storage_account_name
}

output "windows_vm_private_ip" {
  description = "Windows VM Private IP"
  value       = module.windows_vm.private_ip_address
}

output "linux_vm_private_ip" {
  description = "Linux VM Private IP"
  value       = module.linux_vm.private_ip_address
}
