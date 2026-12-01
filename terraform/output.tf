output "resource_group_name" {
  description = "Created resource group"
  value       = azurerm_resource_group.userhub.name
}

output "vm_name" {
  description = "Created virtual machine"
  value       = azurerm_linux_virtual_machine.userhub.name
}

output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = azurerm_public_ip.userhub.ip_address
}

output "vm_private_ip" {
  description = "Private IP address of the VM"
  value       = azurerm_network_interface.userhub.private_ip_address
}

output "ssh_command" {
  description = "Command to connect to the VM"
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.userhub.ip_address}"
}
