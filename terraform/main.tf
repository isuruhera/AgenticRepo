module "resource_group" {
  source = "./modules/resource_group"

  location = var.location
  name     = "rg-${local.name_suffix}"
  tags     = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  containers          = var.storage_containers
  location            = module.resource_group.location
  name                = "st${replace(var.environment, "-", "")}invforecast"
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "service_bus" {
  source = "./modules/service_bus"

  location            = module.resource_group.location
  name                = "sb-${local.name_suffix}"
  queue_name          = var.service_bus_queue_name
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "application_insights" {
  source = "./modules/application_insights"

  location            = module.resource_group.location
  name                = "appi-${local.name_suffix}"
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "key_vault" {
  source = "./modules/key_vault"

  location            = module.resource_group.location
  name                = "kv-${var.environment}-invforecast"
  resource_group_name = module.resource_group.name
  tags                = local.common_tags
}

module "function_app" {
  source = "./modules/function_app"

  application_insights_connection_string = module.application_insights.connection_string
  key_vault_id                           = module.key_vault.id
  location                               = module.resource_group.location
  name                                   = "apf-${local.name_suffix}"
  resource_group_name                    = module.resource_group.name
  runtime_stack                          = var.runtime_stack
  runtime_version                        = var.runtime_version
  service_bus_namespace_name             = module.service_bus.namespace_name
  service_bus_queue_id                   = module.service_bus.queue_id
  storage_account_id                     = module.storage.id
  storage_account_name                   = module.storage.name
  tags                                   = local.common_tags
}
