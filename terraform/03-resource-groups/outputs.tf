# Outputs for Resource Groups

output "connectivity_resource_groups" {
  description = "Connectivity resource group details"
  value = {
    vwanhub = {
      id       = azurerm_resource_group.connectivity_vwanhub.id
      name     = azurerm_resource_group.connectivity_vwanhub.name
      location = azurerm_resource_group.connectivity_vwanhub.location
    }
    bastion = {
      id       = azurerm_resource_group.connectivity_bastion.id
      name     = azurerm_resource_group.connectivity_bastion.name
      location = azurerm_resource_group.connectivity_bastion.location
    }
    bastion_jumpbox = {
      id       = azurerm_resource_group.connectivity_bastion_jumpbox.id
      name     = azurerm_resource_group.connectivity_bastion_jumpbox.name
      location = azurerm_resource_group.connectivity_bastion_jumpbox.location
    }
  }
}

output "identity_resource_groups" {
  description = "Identity resource group details"
  value = {
    vmdc = {
      id       = azurerm_resource_group.identity_vmdc.id
      name     = azurerm_resource_group.identity_vmdc.name
      location = azurerm_resource_group.identity_vmdc.location
    }
    networking = {
      id       = azurerm_resource_group.identity_networking.id
      name     = azurerm_resource_group.identity_networking.name
      location = azurerm_resource_group.identity_networking.location
    }
  }
}

output "management_resource_groups" {
  description = "Management resource group details"
  value = {
    vm = {
      id       = azurerm_resource_group.management_vm.id
      name     = azurerm_resource_group.management_vm.name
      location = azurerm_resource_group.management_vm.location
    }
    networking = {
      id       = azurerm_resource_group.management_networking.id
      name     = azurerm_resource_group.management_networking.name
      location = azurerm_resource_group.management_networking.location
    }
  }
}

output "security_resource_groups" {
  description = "Security resource group details"
  value = {
    vm = {
      id       = azurerm_resource_group.security_vm.id
      name     = azurerm_resource_group.security_vm.name
      location = azurerm_resource_group.security_vm.location
    }
    networking = {
      id       = azurerm_resource_group.security_networking.id
      name     = azurerm_resource_group.security_networking.name
      location = azurerm_resource_group.security_networking.location
    }
  }
}

output "all_resource_groups" {
  description = "List of all resource group names"
  value = [
    azurerm_resource_group.connectivity_vwanhub.name,
    azurerm_resource_group.connectivity_bastion.name,
    azurerm_resource_group.connectivity_bastion_jumpbox.name,
    azurerm_resource_group.identity_vmdc.name,
    azurerm_resource_group.identity_networking.name,
    azurerm_resource_group.management_vm.name,
    azurerm_resource_group.management_networking.name,
    azurerm_resource_group.security_vm.name,
    azurerm_resource_group.security_networking.name,
    azurerm_resource_group.dev_app_01_vm.name,
    azurerm_resource_group.dev_app_01_networking.name,
    azurerm_resource_group.test_app_01_vm.name,
    azurerm_resource_group.test_app_01_networking.name,
    azurerm_resource_group.production_app_01_vm.name,
    azurerm_resource_group.production_app_01_networking.name,
    azurerm_resource_group.sandbox_01_vm.name,
    azurerm_resource_group.sandbox_01_networking.name,
  ]
}