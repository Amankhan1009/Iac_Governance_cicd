variable "project_name" {
  description = "Project name prefix"
  type        = string

  validation {
    condition     = length(var.project_name) > 2
    error_message = "Project name must be at least 3 characters."
  }
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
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

variable "vnet_cidr" {
  description = "CIDR block for VNet"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vnet_cidr))
    error_message = "Invalid VNet CIDR."
  }
}

variable "subnet_cidr" {
  description = "CIDR block for Subnet"
  type        = string

  validation {
    condition     = can(cidrnetmask(var.subnet_cidr))
    error_message = "Invalid Subnet CIDR."
  }
}

# 🔥 Governance-ready additions
variable "extra_tags" {
  description = "Additional tags for compliance"
  type        = map(string)
  default     = {}
}

variable "service_endpoints" {
  description = "Azure service endpoints (e.g., Microsoft.Storage)"
  type        = list(string)
  default     = []
}
