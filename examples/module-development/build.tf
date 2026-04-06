locals {
  rg_name               = "rg-${var.short}-${var.loc}-${var.env}-04"
  security_copilot_name = "seccpcap-${var.short}-${var.loc}-${var.env}-01"
}

module "shared_vars" {
  source = "libre-devops/shared-vars/azurerm"
}

module "rg" {
  source = "libre-devops/rg/azurerm"

  rg_name  = local.rg_name
  location = local.location
  tags     = local.tags
}

module "security_copilot" {
  source = "../../"

  # Naming
  resource_group_id = module.rg.rg_id
  capacity_name     = local.security_copilot_name

  # Core config
  location          = module.rg.rg_location
  number_of_units   = 1
  cross_geo_compute = "NotAllowed"
  geo               = "EU"

  # Overage
  overage_state  = "Limited"
  overage_amount = 1
}

output "security_copilot_id" {
  value = module.security_copilot
}