module "call_center" {
  source                   = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect?ref=baf621fd1036db79b7b60abe08625c574303cf6d" #v1.0.0-beta
  identity_management_type = "SAML"
  instance_alias           = var.instance_alias
  create_admin_user        = true
  admin_user_info = {
    name     = "anupam"
    identity_info = {
      first_name      = "Anupam"
      last_name       = "Anupam"
    }
  }
}