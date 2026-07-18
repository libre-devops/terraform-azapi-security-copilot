output "capacities" {
  description = "Map of capacity name to { id, name, location, units, geo, cross_geo_compute, overage_state, overage_amount, and the raw exported properties }."
  value = {
    for k, r in azapi_resource.this : k => {
      id                = r.id
      name              = r.name
      location          = r.location
      units             = try(r.output.properties.numberOfUnits, null)
      geo               = try(r.output.properties.geo, null)
      cross_geo_compute = try(r.output.properties.crossGeoCompute, null)
      overage_state     = try(r.output.properties.overageState, null)
      overage_amount    = try(r.output.properties.overageAmount, null)
      properties        = try(r.output.properties, null)
    }
  }
}

output "capacity_ids" {
  description = "Map of capacity name to its resource id."
  value       = { for k, r in azapi_resource.this : k => r.id }
}
