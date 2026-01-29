#---------------
# Random String
#---------------
module "random_string" {
  source  = "git::https://github.com/QuantumOpsHub/QuantumOpsHub-terraform-azure-modules.git//randomString?ref=main"
  length  = 4
  lower   = true
  numeric = true
  special = false
  upper   = false
}

#----------------
# Resource Group
#----------------
locals {
  resource_suffix = "hub-dev-cus"
  resource_short  = "evh"
}

module "resource_group" {
  source = "git::https://github.com/QuantumOpsHub/QuantumOpsHub-terraform-azure-modules.git//resourceGroup?ref=main"

  name     = "rg-${local.resource_short}-${local.resource_suffix}-${module.random_string.result}"
  location = "centralus"
  tags = {
    source         = "manual"
    safe-to-delete = "yes"
  }
}

#------------------------
# User Assigned Identity
#------------------------
module "user_assigned_identity" {
  source = "git::https://github.com/QuantumOpsHub/QuantumOpsHub-terraform-azure-modules.git//userAssignedIdentity?ref=main"

  name                = "id-evhns-${local.resource_suffix}-${module.random_string.result}"
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  tags                = module.resource_group.tags
}

#--------------------
# EventHub Namespace
#--------------------
module "eventhub_namespace" {
  source = "git::https://github.com/QuantumOpsHub/QuantumOpsHub-terraform-azure-modules.git//eventHubNamespace?ref=main"

  name                 = "evhns-${local.resource_suffix}-${module.random_string.result}"
  resource_group_name  = module.resource_group.name
  location             = module.resource_group.location
  sku                  = "Standard"
  capacity             = "2"
  auto_inflate_enabled = true
  identity = {
    type         = "UserAssigned"
    identity_ids = [module.user_assigned_identity.id]
  }
  maximum_throughput_units = "3"
  tags                     = module.resource_group.tags
}

#----------
# EventHub
#----------
module "eventhub" {
  source = "git::https://github.com/QuantumOpsHub/QuantumOpsHub-terraform-azure-modules.git//eventHub?ref=main"

  name                = "${local.resource_short}-${local.resource_suffix}-${module.random_string.result}"
  namespace_name      = module.eventhub_namespace.name
  resource_group_name = module.resource_group.name
  partition_count     = "32"
  message_retention   = "7"
  eventhub_authorization_rules = {
    readonly = {
      listen = true
      send   = false
      manage = false
    },
    write = {
      listen = false
      send   = true
      manage = false
    }
  }
  eventhub_consumer_groups = {
    "adx.dev" = {
      user_metadata = null
    },
    "adx.qa" = {
      user_metadata = null
    },
    "adx.prod" = {
      user_metadata = null
    },
  }
}