# Data sources

# Reference existing resource group for VNet
data "azurerm_resource_group" "vnet_rg" {
  name = var.vnet_resource_group
}

# Reference existing VNet
data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = data.azurerm_resource_group.vnet_rg.name
}

# Reference existing subnet
data "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  resource_group_name  = data.azurerm_resource_group.vnet_rg.name
}

# Reference existing resource group for VM
data "azurerm_resource_group" "vm_rg" {
  name = var.resource_group_name
}