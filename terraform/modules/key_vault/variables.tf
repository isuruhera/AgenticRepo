variable "location" {
  description = "Azure region for the Key Vault"
  type        = string
}

variable "name" {
  description = "Name of the Key Vault (3-24 alphanumeric characters and hyphens)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the Key Vault"
  type        = map(string)
  default     = {}
}
