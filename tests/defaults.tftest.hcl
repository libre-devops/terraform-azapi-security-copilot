# Plan-time tests for the module. The provider is mocked, so no credentials and no cloud calls:
#   terraform init -backend=false && terraform test

mock_provider "azapi" {}

variables {
  location          = "uksouth"
  resource_group_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ldo-uks-tst-01"

  compute_capacities = {
    "sccapldoukstst01" = {
      geo = "UK"
    }
  }
}

# Defaults render: 1 SCU, strict residency, NO overage properties (omitted, not nulled), the key
# as the resource name, and the versioned type.
run "defaults_render" {
  command = plan

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].body.properties.numberOfUnits == 1
    error_message = "number_of_units should default to 1."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].body.properties.crossGeoCompute == "NotAllowed"
    error_message = "cross_geo_compute should default to NotAllowed."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].body.properties.geo == "UK"
    error_message = "geo should flow through."
  }

  assert {
    condition     = !contains(keys(azapi_resource.this["sccapldoukstst01"].body.properties), "overageState")
    error_message = "overage properties should be OMITTED when overage_state is null, never sent as null."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].name == "sccapldoukstst01"
    error_message = "The map key should be the resource name."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].type == "Microsoft.SecurityCopilot/capacities@2024-11-01-preview"
    error_message = "The default api_version should land in the resource type."
  }
}

# Limited overage flows through with its bound.
run "limited_overage_flows" {
  command = plan

  variables {
    compute_capacities = {
      "sccapldoukstst01" = {
        geo            = "UK"
        overage_state  = "Limited"
        overage_amount = 2
      }
    }
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].body.properties.overageState == "Limited"
    error_message = "overage_state should flow through."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].body.properties.overageAmount == 2
    error_message = "overage_amount should flow through."
  }
}

# Module and per-capacity tags merge, per-capacity winning by key.
run "tags_merge" {
  command = plan

  variables {
    tags = { Environment = "tst", CostCentre = "1888" }
    compute_capacities = {
      "sccapldoukstst01" = {
        geo  = "UK"
        tags = { CostCentre = "override" }
      }
    }
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].tags["CostCentre"] == "override"
    error_message = "Per-capacity tags should win over module tags by key."
  }

  assert {
    condition     = azapi_resource.this["sccapldoukstst01"].tags["Environment"] == "tst"
    error_message = "Module tags should still land."
  }
}

# Validation: an unknown geo is rejected.
run "rejects_bad_geo" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "MOON" } }
  }

  expect_failures = [var.compute_capacities]
}

# Validation: zero units are rejected (the baseline must provision something).
run "rejects_zero_units" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", number_of_units = 0 } }
  }

  expect_failures = [var.compute_capacities]
}

# Validation: an overage bound without Limited overage is rejected.
run "rejects_amount_without_limited" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", overage_amount = 1 } }
  }

  expect_failures = [var.compute_capacities]
}

# Validation: Limited overage without a bound is rejected.
run "rejects_limited_without_amount" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", overage_state = "Limited" } }
  }

  expect_failures = [var.compute_capacities]
}

# Validation: an unknown overage state is rejected.
run "rejects_bad_overage_state" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", overage_state = "Sometimes" } }
  }

  expect_failures = [var.compute_capacities]
}

# The cost check flags Unlimited overage on every plan.
run "warns_on_unlimited_overage" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", overage_state = "Unlimited" } }
  }

  expect_failures = [check.unlimited_overage_is_visible]
}

# The residency check flags cross-geo compute on every plan.
run "warns_on_cross_geo" {
  command = plan

  variables {
    compute_capacities = { "sccapldoukstst01" = { geo = "UK", cross_geo_compute = "Allowed" } }
  }

  expect_failures = [check.cross_geo_is_visible]
}

# An empty map creates nothing and says so.
run "warns_on_empty" {
  command = plan

  variables {
    compute_capacities = {}
  }

  expect_failures = [check.has_capacities]
}
