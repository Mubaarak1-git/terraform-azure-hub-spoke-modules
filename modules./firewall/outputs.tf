output "firewall_id" {
  description = "Azure Firewall ID"
  value       = azurerm_firewall.this.id
}

output "firewall_name" {
  description = "Azure Firewall name"
  value       = azurerm_firewall.this.name
}

output "firewall_private_ip" {
  description = "Firewall private IP address"
  value       = azurerm_firewall.this.ip_configuration[0].private_ip_address
}

output "public_ip_id" {
  description = "Firewall public IP ID"
  value       = azurerm_public_ip.this.id
}
