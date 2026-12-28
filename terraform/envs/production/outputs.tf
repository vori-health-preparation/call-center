output "call_center_info" {
  description = "Call Center (AWS Connect Instance) Information"
  value = {
    call_center_id  = module.call_center.aws_connect_instance_id
    call_center_arn = module.call_center.aws_connect_instance_arn
    call_center_admin_details = {
      admin_id     = module.call_center.aws_connect_instance_admin_user_id
      admin_arn    = module.call_center.aws_connect_instance_admin_user_arn
      admin_deails = module.call_center.aws_connect_instance_admin_user_details
    }
  }
}

##################################################
# AWS Identity Center (SSO) + AWS Connect
##################################################

output "application_provider_arns" {
  value = local.connect_provider_arns
}

output "relay_state" {
  description = "Fill this value in the Console (application configuration)."
  value       = "https://${var.aws_region}.console.aws.amazon.com/connect/federate/${module.call_center.aws_connect_instance_id}"
}

output "attribute_mappings" {
  description = "Complete These steps in Console (attribute mappings)."
  value = {
    "Subject"                                                = "$${user:email}"
    "https://aws.amazon.com/SAML/Attributes/RoleSessionName" = "$${user:email}"
    "https://aws.amazon.com/SAML/Attributes/Role"            = "${aws_iam_role.connect.arn},${aws_iam_saml_provider.connect.arn}"
  }
}
