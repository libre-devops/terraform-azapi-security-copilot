resource "azapi_resource" "security_copilot_capacity" {
  type                      = "Microsoft.SecurityCopilot/capacities${var.azapi_version}"
  parent_id                 = var.resource_group_id
  name                      = var.capacity_name
  location                  = var.location
  schema_validation_enabled = var.schema_validation_enabled
  response_export_values    = var.response_export_values
  ignore_missing_property   = var.ignore_missing_property
  ignore_null_property      = var.ignore_null_property
  ignore_casing             = var.ignore_casing


  body = {
    properties = {
      numberOfUnits   = var.number_of_units
      crossGeoCompute = var.cross_geo_compute
      geo             = var.geo
      overageState    = var.overage_state
      overageAmount   = var.overage_amount
    }
  }
}