# Route Tables (User Defined Routes)

# ========================================
# Route Table 1: Connectivity - Bastion
# ========================================

resource "azurerm_route_table" "conn_bastion" {
  name                = "route-snet-vnet-conn-bastion-prd-cc-01"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.conn_bastion.name
  
  # Disable BGP route propagation (can be changed based on requirements)
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload = "Connectivity"
      Purpose  = "Bastion Subnet Route Table"
    }
  )
}

# Associate Route Table with Subnet
resource "azurerm_subnet_route_table_association" "conn_bastion" {
  subnet_id      = azurerm_subnet.conn_bastion.id
  route_table_id = azurerm_route_table.conn_bastion.id
}

# ========================================
# Route Table 2: Production App 01
# ========================================

resource "azurerm_route_table" "prd01" {
  name                          = "route-snet-vnet-prd01-prd-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.prd01_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload    = "Production-App-01"
      Purpose     = "Production Subnet Route Table"
      Environment = "Production"
    }
  )
}

resource "azurerm_subnet_route_table_association" "prd01" {
  subnet_id      = azurerm_subnet.prd01.id
  route_table_id = azurerm_route_table.prd01.id
}

# ========================================
# Route Table 3: Dev App 01
# ========================================

resource "azurerm_route_table" "dev01" {
  name                          = "route-snet-vnet-dev01-dev-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.dev01_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload    = "Dev-App-01"
      Purpose     = "Development Subnet Route Table"
      Environment = "Development"
    }
  )
}

resource "azurerm_subnet_route_table_association" "dev01" {
  subnet_id      = azurerm_subnet.dev01.id
  route_table_id = azurerm_route_table.dev01.id
}

# ========================================
# Route Table 4: Test App 01
# ========================================

resource "azurerm_route_table" "test01" {
  name                          = "route-snet-vnet-test01-test-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.test01_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload    = "Test-App-01"
      Purpose     = "Test Subnet Route Table"
      Environment = "Test"
    }
  )
}

resource "azurerm_subnet_route_table_association" "test01" {
  subnet_id      = azurerm_subnet.test01.id
  route_table_id = azurerm_route_table.test01.id
}

# ========================================
# Route Table 5: Identity - Domain Controllers
# ========================================

resource "azurerm_route_table" "identity" {
  name                          = "route-snet-vnet-id-dc-prd-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.id_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload = "Identity"
      Purpose  = "Identity Subnet Route Table"
    }
  )
}

resource "azurerm_subnet_route_table_association" "identity" {
  subnet_id      = azurerm_subnet.identity.id
  route_table_id = azurerm_route_table.identity.id
}

# ========================================
# Route Table 6: Management
# ========================================

resource "azurerm_route_table" "management" {
  name                          = "route-snet-vnet-mgmt-prd-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.mgmt_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload = "Management"
      Purpose  = "Management Subnet Route Table"
    }
  )
}

resource "azurerm_subnet_route_table_association" "management" {
  subnet_id      = azurerm_subnet.management.id
  route_table_id = azurerm_route_table.management.id
}

# ========================================
# Route Table 7: Security
# ========================================

resource "azurerm_route_table" "security" {
  name                          = "route-snet-vnet-sec-prd-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.sec_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload = "Security"
      Purpose  = "Security Subnet Route Table"
    }
  )
}

resource "azurerm_subnet_route_table_association" "security" {
  subnet_id      = azurerm_subnet.security.id
  route_table_id = azurerm_route_table.security.id
}

# ========================================
# Route Table 8: Sandbox 01
# ========================================

resource "azurerm_route_table" "sandbox01" {
  name                          = "route-snet-vnet-sbox01-prd-cc-01"
  location                      = var.location
  resource_group_name           = data.azurerm_resource_group.sbox01_net.name
  disable_bgp_route_propagation = false
  
  tags = merge(
    var.tags,
    {
      Workload    = "Sandbox-01"
      Purpose     = "Sandbox Subnet Route Table"
      Environment = "Sandbox"
    }
  )
}

resource "azurerm_subnet_route_table_association" "sandbox01" {
  subnet_id      = azurerm_subnet.sandbox01.id
  route_table_id = azurerm_route_table.sandbox01.id
}