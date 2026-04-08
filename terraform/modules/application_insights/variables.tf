variable "location" {
  description = "Azure region for Application Insights and Log Analytics"
  type        = string
}

variable "name" {
  description = "Name of the Application Insights resource (must start with appi-)"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "tags" {
  description = "Tags to apply to Application Insights and the Log Analytics workspace"
  type        = map(string)
  default     = {}
}
