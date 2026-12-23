terraform {
  backend "s3" {
    bucket       = "vori-health-preparation"
    key          = "call-center/production/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
