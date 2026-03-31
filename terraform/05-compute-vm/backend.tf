# Backend configuration for VM state
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstatedsl"
    container_name       = "tfstate"
    key                  = "compute-vm.tfstate"
    use_azuread_auth     = true
  }
}