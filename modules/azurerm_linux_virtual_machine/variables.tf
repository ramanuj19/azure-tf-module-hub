variable "vm" {
  description = "Map of Linux virtual machines with NIC, NSG, and subnet association settings"
}

variable "vm_admin_password" {
  description = "Admin password for Linux VMs (pass via TF_VAR_vm_admin_password or pipeline secret)"
  type        = string
  sensitive   = true
}
