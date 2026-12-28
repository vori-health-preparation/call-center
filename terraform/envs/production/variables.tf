variable "aws_region" {
  description = "AWS region used by this example."
  type        = string
  default     = "us-west-2"
}

variable "instance_alias" {
  description = "Instance alias (call center name)"
  type        = string
}

##################################################
# AWS Identity Center (SSO) + AWS Connect
##################################################

variable "identity_center_region" {
  type    = string
  default = "ap-south-1"
}

variable "application_provider_display_name" {
  type    = string
  default = "Amazon Connect"
}

variable "saml_metadata_url" {
  description = "SAML metadata URL of the Amazon Connect application. AWS doesn't expose API to grab this url, so in console, go to: Identity Center > Applications > Add application > catalog > 'Amazon Connect' and copy URL."
  type        = string
}

variable "name_prefix" {
  description = "Name Prefix for SAML related resources like: role, idp, role policy, etc. Default is `connect-sso`."
  type        = string
  default     = "connect-sso"
}

variable "sso_group_names" {
  description = "Identity Center groups allowed to sign in."
  type        = set(string)
}

variable "application_arn" {
  description = "ARN of the Amazon Connect application in Identity Center"
  type        = string
}
