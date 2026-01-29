#----------
# EventHub
#----------
variable "name" {
  description = "(Required) Specifies the name of the EventHub resource. Changing this forces a new resource to be created."
  type        = string
}

variable "namespace_name" {
  description = "(Required) Specifies the name of the EventHub Namespace. Changing this forces a new resource to be created."
  type        = string
}

variable "resource_group_name" {
  description = "(Required) The name of the resource group in which the EventHub's parent Namespace exists. Changing this forces a new resource to be created."
  type        = string
}

variable "partition_count" {
  description = "(Required) Specifies the current number of shards on the Event Hub."
  type        = string
}

variable "message_retention" {
  description = "(Required) Specifies the number of days to retain the events for this Event Hub."
  type        = string
}

variable "capture_description" {
  description = "(Optional) A capture_description block as defined below."
  type        = any
  default     = {}
}

variable "status" {
  description = "(Optional) Specifies the status of the Event Hub resource. Possible values are Active, Disabled and SendDisabled. Defaults to Active."
  type        = string
  default     = "Active"
}

#------------------------------
# EventHub Authorization Rules
#------------------------------
variable "eventhub_authorization_rules" {
  description = "(Optional) A eventhub_authorization_rules block as defined below."
  type        = any
  default     = {}
}

#--------------------------
# EventHub Consumer Groups
#--------------------------
variable "eventhub_consumer_groups" {
  description = "(Optional) A eventhub_consumer_groups block as defined below."
  type        = any
  default     = {}
}