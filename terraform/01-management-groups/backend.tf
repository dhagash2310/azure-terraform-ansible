# Backend configuration for AAD Security Groups state
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "Your-Storage-Name"
    container_name       = "tfstate"
    key                  = "Your Key"
    use_azuread_auth     = true
  }
}