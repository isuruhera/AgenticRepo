data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "main" {
  enable_rbac_authorization = true
  location                  = var.location
  name                      = var.name
  resource_group_name       = var.resource_group_name
  sku_name                  = "standard"
  tenant_id                 = data.azurerm_client_config.current.tenant_id

  tags = var.tags
}
