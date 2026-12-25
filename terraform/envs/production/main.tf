##################################################
# Instance 1
###################################################

module "call_center" {
  source                   = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect?ref=60be3fc52262f8db4ac33176ec74fce8b57c479c" # v0.0.1
  identity_management_type = "SAML"
  instance_alias           = var.instance_alias
  create_admin_user        = true
  admin_user_info = {
    name = "anupam"
    identity_info = {
      first_name = "Anupam"
      last_name  = "Anupam"
    }
  }
}


# Queues
module "reception_queue" {
  source                     = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/queue?ref=bd6ca71a1f9bf77b63ed4df0b7a20b5995edc4cb" # only available at dev version
  description                = "This is to be attached for agents in reception i.e. Reception Routing Profile."
  aws_instance_id            = module.call_center.aws_connect_instance_id
  name                       = "ReceptionQueue"
  default_hours_of_operation = true
  tags = {
    "Name" = "ReceptionQueue"
  }
}

# Routing Profile

locals {
  reception_media_concurrencies = [
    {
      channel                     = "VOICE"
      concurrency                 = 1
      cross_channel_behavior_type = "ROUTE_ANY_CHANNEL"
    },
    {
      channel                     = "CHAT"
      concurrency                 = 3
      cross_channel_behavior_type = "ROUTE_CURRENT_CHANNEL_ONLY"
    }
  ]
  reception_queue_configs = [
    {
      channel  = "VOICE"
      delay    = 2
      priority = 1
      queue_id = module.reception_queue.queue_info.queue_id
    }
  ]
}

module "reception_routing_profile" {
  source              = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/routing-profile?ref=bd6ca71a1f9bf77b63ed4df0b7a20b5995edc4cb" # only available at dev version
  description         = "This Routing Profile is to be attached for agents in reception."
  aws_instance_id     = module.call_center.aws_connect_instance_id
  name                = "Reception Routing Profile"
  media_concurrencies = local.reception_media_concurrencies
  queue_configs       = local.reception_queue_configs
  tags = {
    "Name" = "Reception Routing Profile"
  }
}


# Security Profile

locals {
  basic_security_profile_permissions = [
    "BasicAgentAccess",
    "OutboundCallAccess"
  ]
}

module "outbound_only_security_profile" {
  source          = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/security-profile?ref=f771bccdae3093e9ce1030ba377dc68b0efef63e" # only available at dev version
  aws_instance_id = module.call_center.aws_connect_instance_id
  name            = "OutboundOnly"
  description     = "Only Outbound calls allowed."
  permissions     = local.basic_security_profile_permissions
  tags = {
    "Name" = "Outbound Only Security Profile"
  }
}
