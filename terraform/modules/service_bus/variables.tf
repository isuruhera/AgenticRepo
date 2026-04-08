variable "location" {
  description = "Azure region for the Service Bus namespace"
  type        = string
}

variable "name" {
  description = "Name of the Service Bus namespace"
  type        = string
}

variable "queue_name" {
  description = "Name of the Service Bus queue"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the Service Bus namespace"
  type        = map(string)
  default     = {}
}
