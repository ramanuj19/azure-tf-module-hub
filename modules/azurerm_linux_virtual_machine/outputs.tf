output "vm_ids" {
  description = "Map of VM keys to Linux VM IDs"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.id }
}

output "vm_private_ips" {
  description = "Map of VM keys to private IP addresses"
  value       = { for k, v in azurerm_network_interface.nic : k => v.private_ip_address }
}

output "nsg_ids" {
  description = "Map of VM keys to NSG IDs"
  value       = { for k, v in azurerm_network_security_group.nsg : k => v.id }
}
