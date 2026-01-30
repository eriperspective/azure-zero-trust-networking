variable "prefix" {
  type        = string
  description = "Prefix used for all resources."
}

variable "location" {
  type        = string
  description = "Azure region for deployment."
  default     = "eastus"
}

variable "storage_account_id" {
  type        = string
  description = "Resource ID of the Storage Account for private endpoint creation."
}
