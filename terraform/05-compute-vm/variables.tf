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

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "vm-test-prd-cc-01"
}

variable "vm_size" {
  description = "VM size (using free tier B1s)"
  type        = string
  default     = "Standard_B1s"  # FREE TIER: 750 hours/month
}

variable "admin_username" {
  description = "VM administrator username"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "VM administrator password"
  type        = string
  sensitive   = true
}

variable "ansible_vm_ip" {
  description = "Public IP of Ansible control VM"
  type        = string
  default     = "204.187.68.27"
}

variable "resource_group_name" {
  description = "Resource group for VM resources"
  type        = string
  default     = "rg-prd01-vm-prd-cc-01"
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
  default     = "vnet-prd01-prd-cc-01"
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
  default     = "snet-vnet-prd01-prd-cc-01"
}

variable "vnet_resource_group" {
  description = "Resource group containing the VNet"
  type        = string
  default     = "rg-prd01-net-prd-cc-01"
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "Production"
    Purpose     = "Test VM for Ansible Configuration"
  }
}