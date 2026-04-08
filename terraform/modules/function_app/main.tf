locals {
  # Derive service plan name from function app name by swapping the apf- prefix.
  service_plan_name = "asp-${trimprefix(var.name, "apf-")}"
}

resource "azurerm_service_plan" "main" {
  location            = var.location
  name                = local.service_plan_name
  os_type             = "Linux"
  resource_group_name = var.resource_group_name
  sku_name            = "Y1"

  tags = var.tags
}

resource "azurerm_linux_function_app" "main" {
  builtin_logging_enabled       = false
  location                      = var.location
  name                          = var.name
  resource_group_name           = var.resource_group_name
  service_plan_id               = azurerm_service_plan.main.id
  storage_account_name          = var.storage_account_name
  storage_uses_managed_identity = true

  app_settings = {
    APPLICATIONINSIGHTS_CONNECTION_STRING        = var.application_insights_connection_string
    AzureWebJobsStorage__accountName             = var.storage_account_name
    ServiceBusConnection__fullyQualifiedNamespace = "${var.service_bus_namespace_name}.servicebus.windows.net"
  }

  identity {
    type = "SystemAssigned"
  }

  site_config {
    application_stack {
      dotnet_version              = var.runtime_stack == "dotnet-isolated" ? var.runtime_version : null
      java_version                = var.runtime_stack == "java" ? var.runtime_version : null
      node_version                = var.runtime_stack == "node" ? var.runtime_version : null
      python_version              = var.runtime_stack == "python" ? var.runtime_version : null
      use_dotnet_isolated_runtime = var.runtime_stack == "dotnet-isolated"
    }
  }

  tags = var.tags
}

# ── RBAC: Storage ────────────────────────────────────────────────────────────
#
# All three roles below are data-plane (not control-plane) and are scoped to the
# specific storage account. The Azure Functions runtime requires blob, queue, and
# table access when AzureWebJobsStorage is configured via managed identity.
#
# depends_on is required on each assignment: the system-assigned identity is
# created with the Function App in the same apply, so Azure AD propagation may
# not have completed before the role assignment API is called without it.

resource "azurerm_role_assignment" "function_storage_blob" {
  principal_id         = azurerm_linux_function_app.main.identity[0].principal_id
  role_definition_name = "Storage Blob Data Contributor"
  scope                = var.storage_account_id

  depends_on = [azurerm_linux_function_app.main]
}

resource "azurerm_role_assignment" "function_storage_queue" {
  principal_id         = azurerm_linux_function_app.main.identity[0].principal_id
  role_definition_name = "Storage Queue Data Contributor"
  scope                = var.storage_account_id

  depends_on = [azurerm_linux_function_app.main]
}

resource "azurerm_role_assignment" "function_storage_table" {
  principal_id         = azurerm_linux_function_app.main.identity[0].principal_id
  role_definition_name = "Storage Table Data Contributor"
  scope                = var.storage_account_id

  depends_on = [azurerm_linux_function_app.main]
}

# ── RBAC: Service Bus ─────────────────────────────────────────────────────────
#
# Scoped to the individual queue (not the namespace) for least privilege.
# "Azure Service Bus Data Sender" is a data-plane role; it grants Send only.
# The Function App cannot receive, peek, or manage other queues in the namespace.

resource "azurerm_role_assignment" "function_servicebus_sender" {
  principal_id         = azurerm_linux_function_app.main.identity[0].principal_id
  role_definition_name = "Azure Service Bus Data Sender"
  scope                = var.service_bus_queue_id

  depends_on = [azurerm_linux_function_app.main]
}

# ── RBAC: Key Vault ───────────────────────────────────────────────────────────
#
# "Key Vault Secrets User" is a data-plane role (RBAC model, not legacy access
# policy). It allows Get and List on secrets only — no set, delete, or purge.

resource "azurerm_role_assignment" "function_keyvault_secrets" {
  principal_id         = azurerm_linux_function_app.main.identity[0].principal_id
  role_definition_name = "Key Vault Secrets User"
  scope                = var.key_vault_id

  depends_on = [azurerm_linux_function_app.main]
}
