# Backend configuration for Terraform state
# This stores the state file in Azure Storage Account for team collaboration and state locking

terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstatedsl"
    container_name       = "tfstate"
    key                  = "management-groups.tfstate"
    use_azuread_auth     = true  # Use Azure AD authentication instead of access keys
  }
}