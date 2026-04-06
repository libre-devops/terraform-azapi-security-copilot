variable "azapi_version" {
  type        = string
  description = "API version for the Microsoft.SecurityCopilot/capacities resource, including the '@' prefix."

  default = "@2024-11-01-preview"

  validation {
    condition     = can(regex("^@\\d{4}-\\d{2}-\\d{2}(-preview)?$", var.azapi_version))
    error_message = "azapi_version must be in the format @YYYY-MM-DD or @YYYY-MM-DD-preview."
  }
}

variable "capacity_name" {
  type        = string
  description = "Name of the Security Copilot capacity resource. Must be unique within the resource group."
}

variable "cross_geo_compute" {
  type        = string
  description = "Controls whether cross-geo compute is allowed. Valid values: 'Allowed' or 'NotAllowed'."

  validation {
    condition     = contains(["Allowed", "NotAllowed"], var.cross_geo_compute)
    error_message = "cross_geo_compute must be 'Allowed' or 'NotAllowed'."
  }
}

variable "geo" {
  type        = string
  description = "Geographic boundary for compute/data residency (e.g. 'EU', 'US'). Determines where processing occurs."

  validation {
    condition     = contains(["EU", "US", "UK"], var.geo)
    error_message = "geo must be one of: EU, US, UK."
  }
}

variable "ignore_casing" {
  type        = bool
  description = "Ignore casing differences in property names when comparing API responses."

  default = true
}

variable "ignore_missing_property" {
  type        = bool
  description = "Ignore missing properties in the API response when comparing state. Useful for preview APIs with incomplete schemas."

  default = true
}

variable "ignore_null_property" {
  type        = bool
  description = "Ignore null properties in the API response when comparing state."

  default = true
}

variable "location" {
  type        = string
  description = "Azure region where the Security Copilot capacity will be deployed (e.g. uksouth, westeurope)."
}

variable "number_of_units" {
  type        = number
  description = "Number of Security Compute Units (SCUs) allocated to this capacity. Controls performance and cost."

  validation {
    condition     = var.number_of_units > 0
    error_message = "number_of_units must be greater than 0."
  }
}

variable "overage_amount" {
  type        = number
  description = "Maximum number of additional SCUs allowed when overage is enabled (used when overage_state is 'Limited')."

  validation {
    condition     = var.overage_amount >= 0
    error_message = "overage_amount must be 0 or greater."
  }
}

variable "overage_state" {
  type        = string
  description = "Controls how overage capacity is handled. Valid values: 'Limited' or 'Unlimited'."

  validation {
    condition     = contains(["Limited", "Unlimited"], var.overage_state)
    error_message = "overage_state must be 'Limited' or 'Unlimited'."
  }
}

variable "resource_group_id" {
  type        = string
  description = "The resource ID of the resource group where the Security Copilot capacity will be deployed."
}

variable "response_export_values" {
  type        = list(string)
  description = "List of response fields to export from the AzAPI resource. Use ['*'] to export all properties."

  default = ["*"]
}

variable "schema_validation_enabled" {
  type        = bool
  description = "Enable schema validation for the AzAPI resource. Should typically be false for preview APIs."

  default = false
}
