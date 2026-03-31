# Variable definitions for Management Groups deployment

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "root_management_group_name" {
  description = "Name of the root management group (DSL)"
  type        = string
  default     = "DSL"
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    ManagedBy   = "Terraform"
    Environment = "Production"
    Project     = "Azure-Landing-Zones"
  }
}