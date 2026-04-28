variable "project_name" {
  description = "Project name prefix"
  type        = string

  validation {
    condition     = length(var.project_name) >= 3
    error_message = "Project name must be at least 3 characters."
  }
}

variable "environment" {
  description = "Environment name"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

# 🔥 Required for governance (matches your improved main.tf)
variable "extra_tags" {
  description = "Additional tags for compliance"
  type        = map(string)
  default     = {}
}
