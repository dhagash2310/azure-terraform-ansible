# Variable definitions for Resource Groups deployment

variable "subscription_id" {
  description = "Azure Subscription ID where resource groups will be created"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "location" {
  description = "Primary Azure region for resource groups"
  type        = string
  default     = "canadacentral"
}

variable "tags" {
  description = "Common tags to apply to all resource groups"
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "Production"
    Project     = "Azure-Landing-Zones"
  }
}