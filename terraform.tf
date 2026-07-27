terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    azapi = {
      source = "Azure/azapi"
      # 2.5.0 floor, verified against the published provider schemas: ignore_null_property does
      # not exist below it, so a consumer resolving an older 2.x would fail at init.
      version = ">= 2.5.0, < 3.0.0"
    }
  }
}
