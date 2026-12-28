instance_alias = "vori-call-center"

##################################################
# AWS Identity Center (SSO) + AWS Connect
##################################################

application_arn   = "arn:aws:sso::102338967331:application/ssoins-6595c997c7b05de2/apl-6595c0ee7a36ef71"
saml_metadata_url = "https://portal.sso.ap-south-1.amazonaws.com/saml/metadata/MTAyMzM4OTY3MzMxX2lucy02NTk1YzBlZTdhMzZlZjcx"
sso_group_names   = ["aws-connect-admin"]
