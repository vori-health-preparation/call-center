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