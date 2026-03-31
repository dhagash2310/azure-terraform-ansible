# Backend configuration for AAD Security Groups state
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstatedsl"
    container_name       = "tfstate"
    key                  = "aad-security-groups.tfstate"
    use_azuread_auth     = true
  }
}