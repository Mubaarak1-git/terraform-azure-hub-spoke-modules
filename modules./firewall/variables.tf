variable "firewall_name" {
  description = "Azure Firewall name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "firewall_subnet_id" {
  description = "AzureFirewallSubnet ID"
  type        = string
}

variable "sku_name" {
  description = "Firewall SKU"
  type        = string
  default     = "AZFW_VNet"
}

variable "sku_tier" {
  description = "Firewall tier"
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
}
