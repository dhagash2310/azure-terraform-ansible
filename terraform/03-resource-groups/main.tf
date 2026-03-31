# Resource Groups for all Landing Zones
# Following Azure naming conventions: rg-{workload}-{resource}-{environment}-{region}-{instance}

# ========================================
# Connectivity Resource Groups
# ========================================

resource "azurerm_resource_group" "connectivity_vwanhub" {
  name     = "rg-conn-vwanhub-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Connectivity"
      Purpose            = "Virtual WAN Hub"
      SubscriptionContext = "Connectivity"
    }
  )
}

resource "azurerm_resource_group" "connectivity_bastion" {
  name     = "rg-conn-bast-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Connectivity"
      Purpose            = "Azure Bastion"
      SubscriptionContext = "Connectivity"
    }
  )
}

resource "azurerm_resource_group" "connectivity_bastion_jumpbox" {
  name     = "rg-conn-bastjb-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Connectivity"
      Purpose            = "Bastion Jump Box"
      SubscriptionContext = "Connectivity"
    }
  )
}

# ========================================
# Identity Resource Groups
# ========================================

resource "azurerm_resource_group" "identity_vmdc" {
  name     = "rg-id-vmdc-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Identity"
      Purpose            = "Domain Controller VMs"
      SubscriptionContext = "Identity"
    }
  )
}

resource "azurerm_resource_group" "identity_networking" {
  name     = "rg-id-netdc-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Identity"
      Purpose            = "Domain Controller Networking"
      SubscriptionContext = "Identity"
    }
  )
}

# ========================================
# Management Resource Groups
# ========================================

resource "azurerm_resource_group" "management_vm" {
  name     = "rg-mgmt-vm-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Management"
      Purpose            = "Management VMs"
      SubscriptionContext = "Management"
    }
  )
}

resource "azurerm_resource_group" "management_networking" {
  name     = "rg-mgmt-net-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Management"
      Purpose            = "Management Networking"
      SubscriptionContext = "Management"
    }
  )
}

# ========================================
# Security Resource Groups
# ========================================

resource "azurerm_resource_group" "security_vm" {
  name     = "rg-sec-vm-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Security"
      Purpose            = "Security VMs"
      SubscriptionContext = "Security"
    }
  )
}

resource "azurerm_resource_group" "security_networking" {
  name     = "rg-sec-net-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Security"
      Purpose            = "Security Networking"
      SubscriptionContext = "Security"
    }
  )
}

# ========================================
# Dev-App-01 Resource Groups
# ========================================

resource "azurerm_resource_group" "dev_app_01_vm" {
  name     = "rg-dev01-vm-dev-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Dev-App-01"
      Purpose            = "Development VMs"
      Environment        = "Development"
      SubscriptionContext = "Dev-App-01"
    }
  )
}

resource "azurerm_resource_group" "dev_app_01_networking" {
  name     = "rg-dev01-net-dev-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Dev-App-01"
      Purpose            = "Development Networking"
      Environment        = "Development"
      SubscriptionContext = "Dev-App-01"
    }
  )
}

# ========================================
# Test-App-01 Resource Groups
# ========================================

resource "azurerm_resource_group" "test_app_01_vm" {
  name     = "rg-test01-vm-dev-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Test-App-01"
      Purpose            = "Test VMs"
      Environment        = "Test"
      SubscriptionContext = "Test-App-01"
    }
  )
}

resource "azurerm_resource_group" "test_app_01_networking" {
  name     = "rg-test01-net-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Test-App-01"
      Purpose            = "Test Networking"
      Environment        = "Test"
      SubscriptionContext = "Test-App-01"
    }
  )
}

# ========================================
# Production-App-01 Resource Groups
# ========================================

resource "azurerm_resource_group" "production_app_01_vm" {
  name     = "rg-prd01-vm-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Production-App-01"
      Purpose            = "Production VMs"
      Environment        = "Production"
      SubscriptionContext = "Production-App-01"
    }
  )
}

resource "azurerm_resource_group" "production_app_01_networking" {
  name     = "rg-prd01-net-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Production-App-01"
      Purpose            = "Production Networking"
      Environment        = "Production"
      SubscriptionContext = "Production-App-01"
    }
  )
}

# ========================================
# Sandbox-01 Resource Groups
# ========================================

resource "azurerm_resource_group" "sandbox_01_vm" {
  name     = "rg-sbox01-vm-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Sandbox-01"
      Purpose            = "Sandbox VMs"
      Environment        = "Sandbox"
      SubscriptionContext = "Sandbox-01"
    }
  )
}

resource "azurerm_resource_group" "sandbox_01_networking" {
  name     = "rg-sbox01-net-prd-cc-01"
  location = var.location
  tags = merge(
    var.tags,
    {
      Workload           = "Sandbox-01"
      Purpose            = "Sandbox Networking"
      Environment        = "Sandbox"
      SubscriptionContext = "Sandbox-01"
    }
  )
}