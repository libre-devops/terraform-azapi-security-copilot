```hcl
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
```
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azapi_resource.security_copilot_capacity](https://registry.terraform.io/providers/Azure/azapi/latest/docs/resources/resource) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_azapi_version"></a> [azapi\_version](#input\_azapi\_version) | API version for the Microsoft.SecurityCopilot/capacities resource, including the '@' prefix. | `string` | `"@2024-11-01-preview"` | no |
| <a name="input_capacity_name"></a> [capacity\_name](#input\_capacity\_name) | Name of the Security Copilot capacity resource. Must be unique within the resource group. | `string` | n/a | yes |
| <a name="input_cross_geo_compute"></a> [cross\_geo\_compute](#input\_cross\_geo\_compute) | Controls whether cross-geo compute is allowed. Valid values: 'Allowed' or 'NotAllowed'. | `string` | n/a | yes |
| <a name="input_geo"></a> [geo](#input\_geo) | Geographic boundary for compute/data residency (e.g. 'EU', 'US'). Determines where processing occurs. | `string` | n/a | yes |
| <a name="input_ignore_casing"></a> [ignore\_casing](#input\_ignore\_casing) | Ignore casing differences in property names when comparing API responses. | `bool` | `true` | no |
| <a name="input_ignore_missing_property"></a> [ignore\_missing\_property](#input\_ignore\_missing\_property) | Ignore missing properties in the API response when comparing state. Useful for preview APIs with incomplete schemas. | `bool` | `true` | no |
| <a name="input_ignore_null_property"></a> [ignore\_null\_property](#input\_ignore\_null\_property) | Ignore null properties in the API response when comparing state. | `bool` | `true` | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region where the Security Copilot capacity will be deployed (e.g. uksouth, westeurope). | `string` | n/a | yes |
| <a name="input_number_of_units"></a> [number\_of\_units](#input\_number\_of\_units) | Number of Security Compute Units (SCUs) allocated to this capacity. Controls performance and cost. | `number` | n/a | yes |
| <a name="input_overage_amount"></a> [overage\_amount](#input\_overage\_amount) | Maximum number of additional SCUs allowed when overage is enabled (used when overage\_state is 'Limited'). | `number` | n/a | yes |
| <a name="input_overage_state"></a> [overage\_state](#input\_overage\_state) | Controls how overage capacity is handled. Valid values: 'Limited' or 'Unlimited'. | `string` | n/a | yes |
| <a name="input_resource_group_id"></a> [resource\_group\_id](#input\_resource\_group\_id) | The resource ID of the resource group where the Security Copilot capacity will be deployed. | `string` | n/a | yes |
| <a name="input_response_export_values"></a> [response\_export\_values](#input\_response\_export\_values) | List of response fields to export from the AzAPI resource. Use ['*'] to export all properties. | `list(string)` | <pre>[<br/>  "*"<br/>]</pre> | no |
| <a name="input_schema_validation_enabled"></a> [schema\_validation\_enabled](#input\_schema\_validation\_enabled) | Enable schema validation for the AzAPI resource. Should typically be false for preview APIs. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_capacity_geo"></a> [capacity\_geo](#output\_capacity\_geo) | Configured geographic boundary for the capacity. |
| <a name="output_capacity_properties"></a> [capacity\_properties](#output\_capacity\_properties) | Raw properties returned from the Security Copilot capacity resource. |
| <a name="output_capacity_type"></a> [capacity\_type](#output\_capacity\_type) | Azure resource type of the deployed capacity. |
| <a name="output_capacity_units"></a> [capacity\_units](#output\_capacity\_units) | Number of provisioned Security Compute Units (SCUs). |
| <a name="output_id"></a> [id](#output\_id) | Full Azure resource ID of the Security Copilot capacity. |
| <a name="output_location"></a> [location](#output\_location) | Azure region where the capacity is deployed. |
| <a name="output_name"></a> [name](#output\_name) | Name of the deployed Security Copilot capacity. |
