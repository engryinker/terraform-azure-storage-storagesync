resource "azurerm_storage_sync" "this" {
  for_each = var.storage_sync_services

  name                    = local.storage_sync_services_names[each.key]
  resource_group_name     = var.resource_group_name
  location                = var.location
  incoming_traffic_policy = each.value.incoming_traffic_policy
  tags                    = local.storage_sync_services_tags[each.key]
}

resource "azurerm_storage_sync_group" "this" {
  for_each = var.sync_groups

  name            = local.sync_groups_names[each.key]
  storage_sync_id = azurerm_storage_sync.this[each.value.storage_sync_service_key].id
}
