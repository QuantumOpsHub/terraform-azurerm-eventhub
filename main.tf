#----------
# EventHub
#----------
resource "azurerm_eventhub" "eventhub" {
  name                = var.name
  namespace_name      = var.namespace_name
  resource_group_name = var.resource_group_name
  partition_count     = var.partition_count
  message_retention   = var.message_retention

  dynamic "capture_description" {
    for_each = try(var.capture_description, {}) != {} ? [var.capture_description] : []
    content {
      enabled             = capture_description.value.enabled
      encoding            = capture_description.value.encoding
      interval_in_seconds = lookup(capture_description.value, "interval_in_seconds", 300)
      size_limit_in_bytes = lookup(capture_description.value, "size_limit_in_bytes", 314572800)
      skip_empty_archives = lookup(capture_description.value, "skip_empty_archives", false)
      dynamic "destination" {
        for_each = lookup(capture_description.value, "destination", {}) != {} ? [capture_description.value.destination] : []
        content {
          name                = destination.value.name
          archive_name_format = destination.value.archive_name_format
          blob_container_name = destination.value.blob_container_name
          storage_account_id  = destination.value.storage_account_id
        }
      }
    }
  }

  status = try(var.status, "Active")
}

#------------------------------
# EventHub Authorization Rules
#------------------------------
resource "azurerm_eventhub_authorization_rule" "eventhub_authorization_rule" {
  for_each            = var.eventhub_authorization_rules
  name                = each.key
  namespace_name      = azurerm_eventhub.eventhub.namespace_name
  eventhub_name       = azurerm_eventhub.eventhub.name
  resource_group_name = azurerm_eventhub.eventhub.resource_group_name
  listen              = lookup(each.value, "listen", false)
  send                = lookup(each.value, "send", false)
  manage              = lookup(each.value, "manage", false)
}

#--------------------------
# EventHub Consumer Groups
#--------------------------
resource "azurerm_eventhub_consumer_group" "eventhub_consumer_group" {
  for_each            = var.eventhub_consumer_groups
  name                = each.key
  namespace_name      = azurerm_eventhub.eventhub.namespace_name
  eventhub_name       = azurerm_eventhub.eventhub.name
  resource_group_name = azurerm_eventhub.eventhub.resource_group_name
  user_metadata       = lookup(each.value, "user_metadata", null)
}