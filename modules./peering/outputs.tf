output "peering_id" {
  description = "Virtual Network Peering ID"
  value       = azurerm_virtual_network_peering.this.id
}

output "peering_name" {
  description = "Virtual Network Peering Name"
  value       = azurerm_virtual_network_peering.this.name
}
