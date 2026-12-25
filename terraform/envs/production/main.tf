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
  source                     = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/queue?ref=f977470f8de01daf9d0d34577dcf59ab561c0822" # only available at dev version
  description                = "This is to be attached for users in reception i.e. Sales Routing Profile."
  aws_instance_id            = module.call_center.aws_connect_instance_id
  name                       = "ReceptionQueue"
  default_hours_of_operation = true
  tags = {
    "Name" = "ReceptionQueue"
  }
}
