locals {
  # Derive the Log Analytics workspace name from the App Insights name by swapping the prefix.
  workspace_name = "log-${trimprefix(var.name, "appi-")}"
}

resource "azurerm_log_analytics_workspace" "main" {
  location            = var.location
  name                = local.workspace_name
  resource_group_name = var.resource_group_name
  retention_in_days   = 30
  sku                 = "PerGB2018"

  tags = var.tags
}

resource "azurerm_application_insights" "main" {
  application_type    = "web"
  location            = var.location
  name                = var.name
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.main.id

  tags = var.tags
}
