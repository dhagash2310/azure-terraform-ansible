# Virtual Networks - Updated IP Range: 10.100.x.x

resource "azurerm_virtual_network" "conn_bastion" {
  name                = "vnet-conn-bastion-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.conn_bastion.name
  address_space       = ["10.100.0.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Connectivity", Purpose = "Bastion" })
}

resource "azurerm_virtual_network" "prd01" {
  name                = "vnet-prd01-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.prd01_net.name
  address_space       = ["10.100.4.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Production-App-01", Environment = "Production" })
}

resource "azurerm_virtual_network" "dev01" {
  name                = "vnet-dev01-dev-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.dev01_net.name
  address_space       = ["10.100.8.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Dev-App-01", Environment = "Development" })
}

resource "azurerm_virtual_network" "test01" {
  name                = "vnet-test01-test-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.test01_net.name
  address_space       = ["10.100.12.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Test-App-01", Environment = "Test" })
}

resource "azurerm_virtual_network" "identity" {
  name                = "vnet-id-dc-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.id_net.name
  address_space       = ["10.100.16.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Identity", Purpose = "Domain Controllers" })
}

resource "azurerm_virtual_network" "management" {
  name                = "vnet-mgmt-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.mgmt_net.name
  address_space       = ["10.100.20.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Management" })
}

resource "azurerm_virtual_network" "security" {
  name                = "vnet-sec-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.sec_net.name
  address_space       = ["10.100.24.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Security" })
}

resource "azurerm_virtual_network" "sandbox01" {
  name                = "vnet-sbox01-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.sbox01_net.name
  address_space       = ["10.100.28.0/22"]
  dns_servers         = var.use_custom_dns ? var.custom_dns_servers : null
  tags = merge(var.tags, { Workload = "Sandbox-01", Environment = "Sandbox" })
}
