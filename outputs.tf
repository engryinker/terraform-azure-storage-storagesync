output "storage_sync_services" {
  description = "Map (same keys as var.storage_sync_services) of the created azurerm_storage_sync resources."
  value       = azurerm_storage_sync.this
}

output "sync_groups" {
  description = "Map (same keys as var.sync_groups) of the created azurerm_storage_sync_group resources."
  value       = azurerm_storage_sync_group.this
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    storage_sync_services = local.storage_sync_services_names
    sync_groups           = local.sync_groups_names
  }

  precondition {
    condition     = length(distinct(values(local.storage_sync_services_names))) == length(local.storage_sync_services_names)
    error_message = "Several entries of var.storage_sync_services resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
