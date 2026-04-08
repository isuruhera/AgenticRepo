variable "cost_centre" {
  description = "Cost centre code for billing allocation"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "australiaeast"
}

variable "owner" {
  description = "Team or individual responsible for this system"
  type        = string
}

variable "runtime_stack" {
  description = "Function App language runtime stack"
  type        = string
  default     = "node"

  validation {
    condition     = contains(["node", "dotnet-isolated", "python", "java"], var.runtime_stack)
    error_message = "Runtime stack must be node, dotnet-isolated, python, or java."
  }
}

variable "runtime_version" {
  description = "Version of the Function App runtime stack (e.g. 22 for Node, 8.0 for .NET)"
  type        = string
  default     = "22"
}

variable "service_bus_queue_name" {
  description = "Name of the Service Bus queue for inventory forecast messages"
  type        = string
  default     = "inventory-forecast"
}

variable "storage_containers" {
  description = "List of blob container names to create in the storage account"
  type        = list(string)
  default     = ["forecasts", "archives"]
}
