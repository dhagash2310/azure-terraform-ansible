# Windows Server 2025 Virtual Machine with Ansible integration

# Generate random string for unique names
resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

# Public IP Address (FREE TIER: 1,500 hours/month)
resource "azurerm_public_ip" "vm_pip" {
  name                = "pip-${var.vm_name}"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.vm_rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
  
  tags = merge(
    var.tags,
    {
      Name = "pip-${var.vm_name}"
    }
  )
}

# Network Interface
resource "azurerm_network_interface" "vm_nic" {
  name                = "nic-${var.vm_name}"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.vm_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = data.azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.vm_pip.id
  }

  tags = var.tags
}

# Associate NIC with NSG (defined in nsg-rules.tf)
resource "azurerm_network_interface_security_group_association" "vm_nic_nsg" {
  network_interface_id      = azurerm_network_interface.vm_nic.id
  network_security_group_id = azurerm_network_security_group.vm_nsg.id
}

# Windows Virtual Machine (FREE TIER: B1s - 750 hours/month)
resource "azurerm_windows_virtual_machine" "vm" {
  name                = var.vm_name
  computer_name       = "vm-test-prd01"  # Windows NetBIOS name (15 chars max)
  location            = var.location
  resource_group_name = data.azurerm_resource_group.vm_rg.name
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  
  network_interface_ids = [
    azurerm_network_interface.vm_nic.id
  ]

  # Windows Server 2025 Datacenter
  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2025-datacenter-azure-edition"
    version   = "latest"
  }

  # OS Disk (FREE TIER: 30 GB Standard HDD)
  os_disk {
    name                 = "osdisk-${var.vm_name}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"  # Standard HDD (cheapest)
    disk_size_gb         = 150
  }

  # Enable boot diagnostics
  boot_diagnostics {
    storage_account_uri = null  # Uses managed storage
  }

  tags = merge(
    var.tags,
    {
      Name = var.vm_name
      OS   = "Windows Server 2025"
    }
  )
}

# Custom Script Extension to configure WinRM for Ansible
resource "azurerm_virtual_machine_extension" "winrm_config" {
  name                 = "configure-winrm"
  virtual_machine_id   = azurerm_windows_virtual_machine.vm.id
  publisher            = "Microsoft.Compute"
  type                 = "CustomScriptExtension"
  type_handler_version = "1.10"

  settings = <<SETTINGS
    {
        "fileUris": []
    }
SETTINGS

  protected_settings = <<PROTECTED_SETTINGS
    {
        "commandToExecute": "powershell.exe -ExecutionPolicy Unrestricted -EncodedCommand ${textencodebase64(file("${path.module}/scripts/configure-winrm.ps1"), "UTF-16LE")}"
    }
PROTECTED_SETTINGS

  tags = var.tags
}