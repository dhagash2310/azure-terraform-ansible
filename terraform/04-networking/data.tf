# Data sources to reference existing resources

# Reference existing resource groups
data "azurerm_resource_group" "conn_bastion" {
  name = "rg-conn-bast-prd-cc-01"
}

data "azurerm_resource_group" "prd01_net" {
  name = "rg-prd01-net-prd-cc-01"
}

data "azurerm_resource_group" "dev01_net" {
  name = "rg-dev01-net-dev-cc-01"
}

data "azurerm_resource_group" "test01_net" {
  name = "rg-test01-net-prd-cc-01"
}

data "azurerm_resource_group" "id_net" {
  name = "rg-id-netdc-prd-cc-01"
}

data "azurerm_resource_group" "mgmt_net" {
  name = "rg-mgmt-net-prd-cc-01"
}

data "azurerm_resource_group" "sec_net" {
  name = "rg-sec-net-prd-cc-01"
}

data "azurerm_resource_group" "sbox01_net" {
  name = "rg-sbox01-net-prd-cc-01"
}