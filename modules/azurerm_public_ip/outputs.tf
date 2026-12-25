output "public_ip_addresses" {
  description = "Map of public IP keys to allocated IP addresses"
  value       = { for k, v in azurerm_public_ip.public_ip : k => v.ip_address }
}

output "public_ip_ids" {
  description = "Map of public IP keys to IDs"
  value       = { for k, v in azurerm_public_ip.public_ip : k => v.id }
}
