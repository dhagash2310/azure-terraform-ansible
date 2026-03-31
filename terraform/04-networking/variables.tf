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

variable "custom_dns_servers" {
  description = "Custom DNS servers (Domain Controllers)"
  type        = list(string)
  default     = ["10.100.16.10", "10.100.16.11"]
}

variable "use_custom_dns" {
  description = "Use custom DNS (set true after DCs deployed)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
    Project   = "Azure-Landing-Zones"
  }
}
