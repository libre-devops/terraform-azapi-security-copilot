# Post-plan sanity checks: informational (warn), they never fail an apply.

check "has_capacities" {
  assert {
    condition     = length(var.compute_capacities) > 0
    error_message = "No capacities are defined: the module call creates nothing."
  }
}

# Unlimited overage means above-baseline usage bills unbounded at the pay-as-you-go rate. Legal,
# and right for some estates, but on a resource that bills by the hour it must never be a surprise.
check "unlimited_overage_is_visible" {
  assert {
    condition     = alltrue([for c in values(var.compute_capacities) : c.overage_state != "Unlimited"])
    error_message = "At least one capacity allows UNLIMITED overage: usage above the provisioned baseline bills without bound at the pay-as-you-go rate."
  }
}

# Cross-geo compute lets evaluation burst outside the capacity's data residency geo when local
# capacity is constrained. A residency decision, so it should be visible on every plan.
check "cross_geo_is_visible" {
  assert {
    condition     = alltrue([for c in values(var.compute_capacities) : c.cross_geo_compute == "NotAllowed"])
    error_message = "At least one capacity ALLOWS cross-geo compute: evaluation may leave the capacity's data residency geography under load."
  }
}
