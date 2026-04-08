resource "azurerm_storage_account" "main" {
  account_replication_type = "LRS"
  account_tier             = "Standard"
  location                 = var.location
  min_tls_version          = "TLS1_2"
  name                     = var.name
  resource_group_name      = var.resource_group_name

  blob_properties {
    delete_retention_policy {
      days = 7
    }
  }

  tags = var.tags
}

resource "azurerm_storage_container" "main" {
  for_each = toset(var.containers)

  container_access_type = "private"
  name                  = each.key
  storage_account_id    = azurerm_storage_account.main.id
}
