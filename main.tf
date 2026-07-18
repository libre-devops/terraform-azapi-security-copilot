# Security Copilot compute capacity (billable SCUs), driven through azapi because no azurerm
# resource exists for the type. The provisioned baseline bills per SCU-hour for every hour the
# capacity exists, used or not: apply it last, destroy it first.
resource "azapi_resource" "this" {
  for_each = var.compute_capacities

  type                      = "Microsoft.SecurityCopilot/capacities@${var.api_version}"
  name                      = each.key
  parent_id                 = var.resource_group_id
  location                  = var.location
  tags                      = merge(var.tags, coalesce(each.value.tags, {}))
  schema_validation_enabled = var.schema_validation_enabled

  response_export_values  = each.value.response_export_values
  ignore_missing_property = each.value.ignore_missing_property
  ignore_null_property    = each.value.ignore_null_property
  ignore_casing           = each.value.ignore_casing

  body = {
    properties = merge(
      {
        numberOfUnits   = each.value.number_of_units
        geo             = each.value.geo
        crossGeoCompute = each.value.cross_geo_compute
      },

      # Overage is merged in only when configured: an omitted property provisions no overage,
      # which is the safe default for a resource that bills.
      each.value.overage_state != null ? { overageState = each.value.overage_state } : {},
      each.value.overage_amount != null ? { overageAmount = each.value.overage_amount } : {},
    )
  }
}
