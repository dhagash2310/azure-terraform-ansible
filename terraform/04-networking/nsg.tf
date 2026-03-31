# Network Security Groups (NSGs)

# ========================================
# NSG 1: Connectivity - Bastion
# ========================================

resource "azurerm_network_security_group" "conn_bastion" {
  name                = "nsg-snet-vnet-conn-bastion-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.conn_bastion.name
  
  tags = merge(
    var.tags,
    {
      Workload = "Connectivity"
      Purpose  = "Bastion Subnet NSG"
    }
  )
}

# Baseline security rules for Bastion NSG
resource "azurerm_network_security_rule" "conn_bastion_allow_vnet_inbound" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.conn_bastion.name
  network_security_group_name = azurerm_network_security_group.conn_bastion.name
}

resource "azurerm_network_security_rule" "conn_bastion_allow_lb_inbound" {
  name                        = "AllowAzureLoadBalancerInbound"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "AzureLoadBalancer"
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.conn_bastion.name
  network_security_group_name = azurerm_network_security_group.conn_bastion.name
}

resource "azurerm_network_security_rule" "conn_bastion_deny_all_inbound" {
  name                        = "DenyAllInbound"
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.conn_bastion.name
  network_security_group_name = azurerm_network_security_group.conn_bastion.name
}

# Associate NSG with Subnet
resource "azurerm_subnet_network_security_group_association" "conn_bastion" {
  subnet_id                 = azurerm_subnet.conn_bastion.id
  network_security_group_id = azurerm_network_security_group.conn_bastion.id
}

# ========================================
# NSG 2: Production App 01
# ========================================

resource "azurerm_network_security_group" "prd01" {
  name                = "nsg-snet-vnet-prd01-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.prd01_net.name
  
  tags = merge(
    var.tags,
    {
      Workload    = "Production-App-01"
      Purpose     = "Production Subnet NSG"
      Environment = "Production"
    }
  )
}

resource "azurerm_network_security_rule" "prd01_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.prd01_net.name
  network_security_group_name = azurerm_network_security_group.prd01.name
}

resource "azurerm_subnet_network_security_group_association" "prd01" {
  subnet_id                 = azurerm_subnet.prd01.id
  network_security_group_id = azurerm_network_security_group.prd01.id
}

# ========================================
# NSG 3: Dev App 01
# ========================================

resource "azurerm_network_security_group" "dev01" {
  name                = "nsg-snet-vnet-dev01-dev-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.dev01_net.name
  
  tags = merge(
    var.tags,
    {
      Workload    = "Dev-App-01"
      Purpose     = "Development Subnet NSG"
      Environment = "Development"
    }
  )
}

resource "azurerm_network_security_rule" "dev01_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.dev01_net.name
  network_security_group_name = azurerm_network_security_group.dev01.name
}

resource "azurerm_subnet_network_security_group_association" "dev01" {
  subnet_id                 = azurerm_subnet.dev01.id
  network_security_group_id = azurerm_network_security_group.dev01.id
}

# ========================================
# NSG 4: Test App 01
# ========================================

resource "azurerm_network_security_group" "test01" {
  name                = "nsg-snet-vnet-test01-test-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.test01_net.name
  
  tags = merge(
    var.tags,
    {
      Workload    = "Test-App-01"
      Purpose     = "Test Subnet NSG"
      Environment = "Test"
    }
  )
}

resource "azurerm_network_security_rule" "test01_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.test01_net.name
  network_security_group_name = azurerm_network_security_group.test01.name
}

resource "azurerm_subnet_network_security_group_association" "test01" {
  subnet_id                 = azurerm_subnet.test01.id
  network_security_group_id = azurerm_network_security_group.test01.id
}

# ========================================
# NSG 5: Identity - Domain Controllers
# ========================================

resource "azurerm_network_security_group" "identity" {
  name                = "nsg-snet-vnet-id-dc-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.id_net.name
  
  tags = merge(
    var.tags,
    {
      Workload = "Identity"
      Purpose  = "Domain Controller Subnet NSG"
    }
  )
}

resource "azurerm_network_security_rule" "identity_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.id_net.name
  network_security_group_name = azurerm_network_security_group.identity.name
}

resource "azurerm_subnet_network_security_group_association" "identity" {
  subnet_id                 = azurerm_subnet.identity.id
  network_security_group_id = azurerm_network_security_group.identity.id
}

# ========================================
# NSG 6: Management
# ========================================

resource "azurerm_network_security_group" "management" {
  name                = "nsg-snet-vnet-mgmt-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.mgmt_net.name
  
  tags = merge(
    var.tags,
    {
      Workload = "Management"
      Purpose  = "Management Subnet NSG"
    }
  )
}

resource "azurerm_network_security_rule" "management_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.mgmt_net.name
  network_security_group_name = azurerm_network_security_group.management.name
}

resource "azurerm_subnet_network_security_group_association" "management" {
  subnet_id                 = azurerm_subnet.management.id
  network_security_group_id = azurerm_network_security_group.management.id
}

# ========================================
# NSG 7: Security
# ========================================

resource "azurerm_network_security_group" "security" {
  name                = "nsg-snet-vnet-sec-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.sec_net.name
  
  tags = merge(
    var.tags,
    {
      Workload = "Security"
      Purpose  = "Security Subnet NSG"
    }
  )
}

resource "azurerm_network_security_rule" "security_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.sec_net.name
  network_security_group_name = azurerm_network_security_group.security.name
}

resource "azurerm_subnet_network_security_group_association" "security" {
  subnet_id                 = azurerm_subnet.security.id
  network_security_group_id = azurerm_network_security_group.security.id
}

# ========================================
# NSG 8: Sandbox 01
# ========================================

resource "azurerm_network_security_group" "sandbox01" {
  name                = "nsg-snet-vnet-sbox01-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.sbox01_net.name
  
  tags = merge(
    var.tags,
    {
      Workload    = "Sandbox-01"
      Purpose     = "Sandbox Subnet NSG"
      Environment = "Sandbox"
    }
  )
}

resource "azurerm_network_security_rule" "sandbox01_allow_vnet" {
  name                        = "AllowVnetInbound"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "VirtualNetwork"
  destination_address_prefix  = "VirtualNetwork"
  resource_group_name         = data.azurerm_resource_group.sbox01_net.name
  network_security_group_name = azurerm_network_security_group.sandbox01.name
}

resource "azurerm_subnet_network_security_group_association" "sandbox01" {
  subnet_id                 = azurerm_subnet.sandbox01.id
  network_security_group_id = azurerm_network_security_group.sandbox01.id
}