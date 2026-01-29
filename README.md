## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >=0.13 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >=4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >=4.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_eventhub.eventhub](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/eventhub) | resource |
| [azurerm_eventhub_authorization_rule.eventhub_authorization_rule](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/eventhub_authorization_rule) | resource |
| [azurerm_eventhub_consumer_group.eventhub_consumer_group](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/eventhub_consumer_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_capture_description"></a> [capture\_description](#input\_capture\_description) | (Optional) A capture\_description block as defined below. | `any` | `{}` | no |
| <a name="input_eventhub_authorization_rules"></a> [eventhub\_authorization\_rules](#input\_eventhub\_authorization\_rules) | (Optional) A eventhub\_authorization\_rules block as defined below. | `any` | `{}` | no |
| <a name="input_eventhub_consumer_groups"></a> [eventhub\_consumer\_groups](#input\_eventhub\_consumer\_groups) | (Optional) A eventhub\_consumer\_groups block as defined below. | `any` | `{}` | no |
| <a name="input_message_retention"></a> [message\_retention](#input\_message\_retention) | (Required) Specifies the number of days to retain the events for this Event Hub. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | (Required) Specifies the name of the EventHub resource. Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_namespace_name"></a> [namespace\_name](#input\_namespace\_name) | (Required) Specifies the name of the EventHub Namespace. Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_partition_count"></a> [partition\_count](#input\_partition\_count) | (Required) Specifies the current number of shards on the Event Hub. | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | (Required) The name of the resource group in which the EventHub's parent Namespace exists. Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_status"></a> [status](#input\_status) | (Optional) Specifies the status of the Event Hub resource. Possible values are Active, Disabled and SendDisabled. Defaults to Active. | `string` | `"Active"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The ID of the EventHub. |
| <a name="output_name"></a> [name](#output\_name) | The Name of the EventHub. |
| <a name="output_partition_ids"></a> [partition\_ids](#output\_partition\_ids) | The identifiers for partitions created for Event Hubs. |
