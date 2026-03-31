#!/bin/bash
P="/home/claude/azure-terraform-ansible-final"
cd "$P"

# ==========================================
# NETWORKING MODULE - COMPLETE WITH NEW IPS
# ==========================================

# VNets with 10.100.x.x
cat > terraform/04-networking/vnets.tf << 'EOF'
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
EOF

# Subnets
cat > terraform/04-networking/subnets.tf << 'EOF'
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
EOF

# Variables
cat > terraform/04-networking/variables.tf << 'EOF'
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "canadacentral"
}

variable "custom_dns_servers" {
  description = "Custom DNS servers (Domain Controllers)"
  type        = list(string)
  default     = ["10.100.16.10", "10.100.16.11"]
}

variable "use_custom_dns" {
  description = "Use custom DNS (set true after DCs deployed)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
    Project   = "Azure-Landing-Zones"
  }
}
EOF

# Example tfvars
cat > terraform/04-networking/terraform.tfvars.example << 'EOF'
# COPY TO terraform.tfvars AND UPDATE

subscription_id = "YOUR_SUBSCRIPTION_ID"
tenant_id       = "YOUR_TENANT_ID"
location        = "canadacentral"

# Set to true after deploying Domain Controllers
use_custom_dns = false

custom_dns_servers = [
  "10.100.16.10",  # Domain Controller 1
  "10.100.16.11"   # Domain Controller 2
]

tags = {
  ManagedBy   = "Terraform"
  Environment = "Production"
  Project     = "Azure-Landing-Zones"
  Company     = "YOUR_COMPANY"
}
EOF

echo "✅ Added complete networking module with new IPs"

# Count files
echo "📊 Total Terraform files: $(find terraform -name "*.tf" | wc -l)"
echo "📊 Total files: $(find . -type f | wc -l)"

