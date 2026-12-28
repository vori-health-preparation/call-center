terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    http = {
      source  = "hashicorp/http"
      version = ">= 3.4"
    }
  }
}

provider "aws" {
  default_tags {
    tags = {
      Terraform = "true"
    }
  }
  region = var.aws_region
}

provider "aws" {
  alias  = "idc"
  region = var.identity_center_region
}
