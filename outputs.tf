output "capacity_geo" {
  description = "Configured geographic boundary for the capacity."
  value       = azapi_resource.security_copilot_capacity.output.properties.geo
}

output "capacity_properties" {
  description = "Raw properties returned from the Security Copilot capacity resource."
  value       = azapi_resource.security_copilot_capacity.output.properties
}

output "capacity_type" {
  description = "Azure resource type of the deployed capacity."
  value       = azapi_resource.security_copilot_capacity.type
}

output "capacity_units" {
  description = "Number of provisioned Security Compute Units (SCUs)."
  value       = azapi_resource.security_copilot_capacity.output.properties.numberOfUnits
}

output "id" {
  description = "Full Azure resource ID of the Security Copilot capacity."
  value       = azapi_resource.security_copilot_capacity.id
}

output "location" {
  description = "Azure region where the capacity is deployed."
  value       = azapi_resource.security_copilot_capacity.location
}

output "name" {
  description = "Name of the deployed Security Copilot capacity."
  value       = azapi_resource.security_copilot_capacity.name
}
