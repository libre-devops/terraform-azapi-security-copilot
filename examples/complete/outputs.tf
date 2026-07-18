output "capacities" {
  description = "Full capacity details, including the exported properties."
  value       = module.security_copilot_capacity.capacities
}

output "capacity_ids" {
  description = "Map of capacity name to resource id."
  value       = module.security_copilot_capacity.capacity_ids
}
