locals {
  location = lookup(var.regions, var.loc, "uksouth")
  rg_name  = "rg-${var.short}-${var.loc}-${terraform.workspace}-001"
  cap_name = "sccap${var.short}${var.loc}${terraform.workspace}01"
}

module "tags" {
  source  = "libre-devops/tags/azurerm"
  version = "~> 4.0"

  cost_centre     = "1888/67"
  owner           = "platform@example.com"
  deployed_branch = var.deployed_branch
  deployed_repo   = var.deployed_repo
}

module "rg" {
  source  = "libre-devops/rg/azurerm"
  version = "~> 4.0"

  resource_groups = [{ name = local.rg_name, location = local.location, tags = module.tags.tags }]
}

# COST: applying this example provisions a REAL Security Copilot capacity that bills per SCU-hour
# for every hour it exists, used or not, and the Limited overage can bill above the baseline on
# real usage. Destroy it in the same sitting (just e2e complete applies then always destroys).
#
# The complete shape: a provisioned baseline with a BOUNDED overage valve (bills only for usage
# above the baseline, at the pay-as-you-go rate), strict UK residency (cross-geo compute stays
# NotAllowed, the default), and per-capacity tags merging over the module tags.
module "security_copilot_capacity" {
  source = "../../"

  resource_group_id = module.rg.ids[local.rg_name]
  location          = local.location
  tags              = module.tags.tags

  compute_capacities = {
    (local.cap_name) = {
      geo             = "UK"
      number_of_units = 1
      overage_state   = "Limited"
      overage_amount  = 1

      tags = { Purpose = "security-copilot-demo" }
    }
  }
}
