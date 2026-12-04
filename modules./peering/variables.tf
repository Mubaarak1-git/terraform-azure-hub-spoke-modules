variable "peering_name" {
  description = "Hub to Spoke peering name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
}

variable "hub_vnet_name" {
  description = "Hub VNet name"
  type        = string
}

variable "remote_vnet_id" {
  description = "Remote VNet ID"
  type        = string
}
