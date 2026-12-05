output "vm_id" {
  description = "Linux VM ID"
  value       = azurerm_linux_virtual_machine.this.id
}

output "vm_name" {
  description = "Linux VM name"
  value       = azurerm_linux_virtual_machine.this.name
}

output "private_ip_address" {
  description = "Private IP Address"
  value       = azurerm_network_interface.this.private_ip_address
}

output "nic_id" {
  description = "Network Interface ID"
  value       = azurerm_network_interface.this.id
}
