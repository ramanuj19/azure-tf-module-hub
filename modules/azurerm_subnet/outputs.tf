output "subnet_ids" {
  description = "Map of subnet keys to IDs"
  value       = { for k, v in azurerm_subnet.subnet : k => v.id }
}
