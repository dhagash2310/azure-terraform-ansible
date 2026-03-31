# Subnets - Updated IP Range: 10.100.x.x

resource "azurerm_subnet" "conn_bastion" {
  name                 = "snet-vnet-conn-bastion-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.conn_bastion.name
  virtual_network_name = azurerm_virtual_network.conn_bastion.name
  address_prefixes     = ["10.100.0.0/25"]
}

resource "azurerm_subnet" "prd01" {
  name                 = "snet-vnet-prd01-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.prd01_net.name
  virtual_network_name = azurerm_virtual_network.prd01.name
  address_prefixes     = ["10.100.4.0/25"]
}

resource "azurerm_subnet" "dev01" {
  name                 = "snet-vnet-dev01-dev-cc-01"
  resource_group_name  = data.azurerm_resource_group.dev01_net.name
  virtual_network_name = azurerm_virtual_network.dev01.name
  address_prefixes     = ["10.100.8.0/25"]
}

resource "azurerm_subnet" "test01" {
  name                 = "snet-vnet-test01-dev-cc-01"
  resource_group_name  = data.azurerm_resource_group.test01_net.name
  virtual_network_name = azurerm_virtual_network.test01.name
  address_prefixes     = ["10.100.12.0/25"]
}

resource "azurerm_subnet" "identity" {
  name                 = "snet-vnet-id-dc-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.id_net.name
  virtual_network_name = azurerm_virtual_network.identity.name
  address_prefixes     = ["10.100.16.0/25"]
}

resource "azurerm_subnet" "management" {
  name                 = "snet-vnet-mgmt-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.mgmt_net.name
  virtual_network_name = azurerm_virtual_network.management.name
  address_prefixes     = ["10.100.20.0/25"]
}

resource "azurerm_subnet" "security" {
  name                 = "snet-vnet-sec-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.sec_net.name
  virtual_network_name = azurerm_virtual_network.security.name
  address_prefixes     = ["10.100.24.0/25"]
}

resource "azurerm_subnet" "sandbox01" {
  name                 = "snet-vnet-sbox01-prd-cc-01"
  resource_group_name  = data.azurerm_resource_group.sbox01_net.name
  virtual_network_name = azurerm_virtual_network.sandbox01.name
  address_prefixes     = ["10.100.28.0/25"]
}
