variable "containers" {
  description = "List of blob container names to create"
  type        = list(string)
  default     = []
}

variable "location" {
  description = "Azure region for the storage account"
  type        = string
}

variable "name" {
  description = "Name of the storage account (3-24 lowercase alphanumeric characters)"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "Storage account name must be 3-24 lowercase alphanumeric characters."
  }
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the storage account"
  type        = map(string)
  default     = {}
}
