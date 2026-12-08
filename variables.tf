variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "UK South"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "admin_username" {
  description = "Administrator username for virtual machines"
  type        = string
}

variable "admin_password" {
  description = "Administrator password for virtual machines"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Common resource tags"

  type = map(string)

  default = {
    Environment = "Production"
    Project     = "Azure-Hub-Spoke"
    ManagedBy   = "Terraform"
  }
}
