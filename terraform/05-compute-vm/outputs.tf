output "vm_name" {
  description = "Virtual machine name"
  value       = azurerm_windows_virtual_machine.vm.name
}

output "vm_id" {
  description = "Virtual machine ID"
  value       = azurerm_windows_virtual_machine.vm.id
}

output "public_ip" {
  description = "Public IP address"
  value       = azurerm_public_ip.vm_pip.ip_address
}

output "private_ip" {
  description = "Private IP address"
  value       = azurerm_network_interface.vm_nic.private_ip_address
}

output "admin_username" {
  description = "Administrator username"
  value       = azurerm_windows_virtual_machine.vm.admin_username
}

output "rdp_connection" {
  description = "RDP connection command"
  value       = "mstsc /v:${azurerm_public_ip.vm_pip.ip_address}"
}

output "ansible_connection_test" {
  description = "Command to test Ansible connectivity"
  value       = "ansible windows_vm -m win_ping -i ansible/inventory.ini"
}

output "ansible_inventory_snippet" {
  description = "Add this to your Ansible inventory"
  value       = <<-EOT
  [windows]
  ${azurerm_windows_virtual_machine.vm.name} ansible_host=${azurerm_public_ip.vm_pip.ip_address}
  
  [windows:vars]
  ansible_user=${azurerm_windows_virtual_machine.vm.admin_username}
  ansible_password=YOUR_PASSWORD_HERE
  ansible_connection=winrm
  ansible_winrm_transport=ntlm
  ansible_winrm_server_cert_validation=ignore
  ansible_port=5986
  EOT
}