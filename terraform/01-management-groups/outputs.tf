# Outputs for Management Groups
# These can be referenced by other Terraform configurations

output "dsl_management_group_id" {
  description = "ID of the DSL root management group"
  value       = azurerm_management_group.dsl.id
}

output "platform_management_group_id" {
  description = "ID of the Platform management group"
  value       = azurerm_management_group.platform.id
}

output "connectivity_management_group_id" {
  description = "ID of the Connectivity management group"
  value       = azurerm_management_group.connectivity.id
}

output "identity_management_group_id" {
  description = "ID of the Identity management group"
  value       = azurerm_management_group.identity.id
}

output "management_management_group_id" {
  description = "ID of the Management management group"
  value       = azurerm_management_group.management.id
}

output "security_management_group_id" {
  description = "ID of the Security management group"
  value       = azurerm_management_group.security.id
}

output "landing_zones_management_group_id" {
  description = "ID of the Landing Zones management group"
  value       = azurerm_management_group.landing_zones.id
}

output "corp_management_group_id" {
  description = "ID of the Corp management group"
  value       = azurerm_management_group.corp.id
}

output "online_management_group_id" {
  description = "ID of the Online management group"
  value       = azurerm_management_group.online.id
}

output "management_group_hierarchy" {
  description = "Complete management group hierarchy"
  value = {
    dsl = {
      name = azurerm_management_group.dsl.name
      id   = azurerm_management_group.dsl.id
      platform = {
        connectivity = azurerm_management_group.connectivity.id
        identity     = azurerm_management_group.identity.id
        management   = azurerm_management_group.management.id
        security     = azurerm_management_group.security.id
      }
      landing_zones = {
        corp = {
          dev_app_01        = azurerm_management_group.dev_app_01.id
          test_app_01       = azurerm_management_group.test_app_01.id
          production_app_01 = azurerm_management_group.production_app_01.id
        }
        online = {
          sandbox_01 = azurerm_management_group.sandbox_01.id
        }
      }
    }
  }
}