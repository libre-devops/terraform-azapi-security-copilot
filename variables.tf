variable "api_version" {
  description = "API version for Microsoft.SecurityCopilot/capacities, without the '@' prefix. Preview only today; variablised so it is never pinned to a stale value."
  type        = string
  default     = "2024-11-01-preview"

  validation {
    condition     = can(regex("^\\d{4}-\\d{2}-\\d{2}(-preview)?$", var.api_version))
    error_message = "api_version must be in the format YYYY-MM-DD or YYYY-MM-DD-preview."
  }
}

variable "compute_capacities" {
  description = <<DESC
Security Copilot compute capacities (Microsoft.SecurityCopilot/capacities) keyed by resource name.

COST: the provisioned baseline (number_of_units) bills per SCU-hour for every hour the capacity
EXISTS, used or not; the cost lever is capacity lifetime, not prompt volume. Overage is optional
and OMITTED unless overage_state is set: overage units bill only for usage ABOVE the baseline, at
the higher pay-as-you-go rate, so they are a throttling safety valve rather than a cost saver.
Limited overage needs an overage_amount bound; Unlimited deliberately has none (a check makes that
visible on every plan).

geo pins data residency for evaluation; cross_geo_compute controls whether evaluation may burst
outside it when local capacity is constrained (NotAllowed, the default, keeps residency strict).
DESC

  type = map(object({
    number_of_units   = optional(number, 1)
    geo               = string
    cross_geo_compute = optional(string, "NotAllowed")
    overage_state     = optional(string)
    overage_amount    = optional(number)

    tags = optional(map(string))

    response_export_values  = optional(list(string), ["*"])
    ignore_missing_property = optional(bool, true)
    ignore_null_property    = optional(bool, true)
    ignore_casing           = optional(bool, true)
  }))
  default = {}

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : c.number_of_units > 0])
    error_message = "number_of_units must be greater than 0."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : contains(["EU", "US", "UK"], c.geo)])
    error_message = "geo must be one of: EU, US, UK."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : contains(["Allowed", "NotAllowed"], c.cross_geo_compute)])
    error_message = "cross_geo_compute must be 'Allowed' or 'NotAllowed'."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : c.overage_state == null || try(contains(["Limited", "Unlimited"], c.overage_state), false)])
    error_message = "overage_state must be null (no overage), 'Limited' or 'Unlimited'."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : c.overage_amount == null || try(c.overage_amount >= 0, false)])
    error_message = "overage_amount must be 0 or greater when set."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : c.overage_amount == null || c.overage_state == "Limited"])
    error_message = "overage_amount only applies when overage_state is 'Limited' (Unlimited has no bound; null has no overage)."
  }

  validation {
    condition     = alltrue([for c in values(var.compute_capacities) : c.overage_state != "Limited" || c.overage_amount != null])
    error_message = "overage_state 'Limited' needs an overage_amount bound."
  }
}

variable "location" {
  description = "Azure region for the capacities. Verify the resource provider's supported regions; the geo (data residency) is set per capacity."
  type        = string
}

variable "resource_group_id" {
  description = "Resource id of the resource group the capacities deploy into."
  type        = string
}

variable "schema_validation_enabled" {
  description = "azapi schema validation for the resource body. Off by default: the API is preview and its published schema lags the accepted properties."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to every capacity; per-capacity tags merge over them by key."
  type        = map(string)
  default     = {}
}
