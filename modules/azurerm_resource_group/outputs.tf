output "resource_group_ids" {
  description = "Map of resource group keys to IDs"
  value       = { for k, v in azurerm_resource_group.rg : k => v.id }
}

output "resource_group_names" {
  description = "Map of resource group keys to names"
  value       = { for k, v in azurerm_resource_group.rg : k => v.name }
}
