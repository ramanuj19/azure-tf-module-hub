output "vnet_ids" {
  description = "Map of virtual network keys to IDs"
  value       = { for k, v in azurerm_virtual_network.vnet : k => v.id }
}
