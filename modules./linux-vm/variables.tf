variable "vm_name" {
  description = "Linux VM name"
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

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "vm_size" {
  description = "Virtual Machine size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Linux administrator username"
  type        = string
}

variable "admin_password" {
  description = "Linux administrator password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
}
