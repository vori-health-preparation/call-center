variable "aws_region" {
  description = "AWS region used by this example."
  type        = string
  default     = "us-west-2"
}

variable "instance_alias" {
  description = "Instance alias (call center name)"
  type        = string
}