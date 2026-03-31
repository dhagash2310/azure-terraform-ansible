# Management Group Hierarchy for DSL Organization
# Following Azure Cloud Adoption Framework (CAF) best practices

# Root Management Group - DSL
resource "azurerm_management_group" "dsl" {
  display_name = var.root_management_group_name
  name         = var.root_management_group_name
}

# ========================================
# Platform Management Groups
# ========================================

# Platform - Parent for all platform services
resource "azurerm_management_group" "platform" {
  display_name               = "Platform"
  name                       = "Platform"
  parent_management_group_id = azurerm_management_group.dsl.id
}

# Connectivity - Network hub, VPN, ExpressRoute, DNS
resource "azurerm_management_group" "connectivity" {
  display_name               = "Connectivity"
  name                       = "Connectivity"
  parent_management_group_id = azurerm_management_group.platform.id
}

# Identity - Domain Controllers, Azure AD DS
resource "azurerm_management_group" "identity" {
  display_name               = "Identity"
  name                       = "Identity"
  parent_management_group_id = azurerm_management_group.platform.id
}

# Management - Log Analytics, Automation, Monitoring
resource "azurerm_management_group" "management" {
  display_name               = "Management"
  name                       = "Management"
  parent_management_group_id = azurerm_management_group.platform.id
}

# Security - Security Center, Sentinel, Key Vault
resource "azurerm_management_group" "security" {
  display_name               = "Security"
  name                       = "Security"
  parent_management_group_id = azurerm_management_group.platform.id
}

# ========================================
# Landing Zones Management Groups
# ========================================

# Landing Zones - Parent for all application landing zones
resource "azurerm_management_group" "landing_zones" {
  display_name               = "Landing-Zones"
  name                       = "Landing-Zones"
  parent_management_group_id = azurerm_management_group.dsl.id
}

# Corp - Corporate connected applications
resource "azurerm_management_group" "corp" {
  display_name               = "Corp"
  name                       = "Corp"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

# Dev-App-01 - Development application landing zone
resource "azurerm_management_group" "dev_app_01" {
  display_name               = "Dev-App-01"
  name                       = "Dev-App-01"
  parent_management_group_id = azurerm_management_group.corp.id
}

# Test-App-01 - Test application landing zone
resource "azurerm_management_group" "test_app_01" {
  display_name               = "Test-App-01"
  name                       = "Test-App-01"
  parent_management_group_id = azurerm_management_group.corp.id
}

# Production-App-01 - Production application landing zone
resource "azurerm_management_group" "production_app_01" {
  display_name               = "Production-App-01"
  name                       = "Production-App-01"
  parent_management_group_id = azurerm_management_group.corp.id
}

# Online - Internet-facing applications
resource "azurerm_management_group" "online" {
  display_name               = "Online"
  name                       = "Online"
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

# Sandbox-01 - Sandbox/experimentation environment
resource "azurerm_management_group" "sandbox_01" {
  display_name               = "Sandbox-01"
  name                       = "Sandbox-01"
  parent_management_group_id = azurerm_management_group.online.id
}