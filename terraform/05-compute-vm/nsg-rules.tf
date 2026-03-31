# Network Security Group for VM

resource "azurerm_network_security_group" "vm_nsg" {
  name                = "nsg-${var.vm_name}"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.vm_rg.name

  tags = var.tags
}

# Allow RDP from Ansible VM
resource "azurerm_network_security_rule" "allow_rdp_from_ansible" {
  name                        = "AllowRDP-From-Ansible"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = var.ansible_vm_ip
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.vm_rg.name
  network_security_group_name = azurerm_network_security_group.vm_nsg.name
}

# Allow WinRM (HTTPS) from Ansible VM
resource "azurerm_network_security_rule" "allow_winrm_from_ansible" {
  name                        = "AllowWinRM-From-Ansible"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "5986"
  source_address_prefix       = var.ansible_vm_ip
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.vm_rg.name
  network_security_group_name = azurerm_network_security_group.vm_nsg.name
}

# Allow WinRM (HTTP) from Ansible VM (for testing - can be removed later)
resource "azurerm_network_security_rule" "allow_winrm_http_from_ansible" {
  name                        = "AllowWinRM-HTTP-From-Ansible"
  priority                    = 120
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "5985"
  source_address_prefix       = var.ansible_vm_ip
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.vm_rg.name
  network_security_group_name = azurerm_network_security_group.vm_nsg.name
}

# Deny all other inbound traffic
resource "azurerm_network_security_rule" "deny_all_inbound" {
  name                        = "DenyAllInbound"
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.vm_rg.name
  network_security_group_name = azurerm_network_security_group.vm_nsg.name
}