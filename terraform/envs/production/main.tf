module "call_center" {
  source                   = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect?ref=51a7a2d698dcf16ca63e8a1d4a2f940e3d3ff1d0" # dev version from main branch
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