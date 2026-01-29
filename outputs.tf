#----------
# EventHub
#----------
output "name" {
  description = "The Name of the EventHub."
  value       = azurerm_eventhub.eventhub.name
}

output "id" {
  description = "The ID of the EventHub."
  value       = azurerm_eventhub.eventhub.id
}

output "partition_ids" {
  description = "The identifiers for partitions created for Event Hubs."
  value       = azurerm_eventhub.eventhub.partition_ids
}