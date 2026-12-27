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
  source                     = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/queue?ref=bd6ca71a1f9bf77b63ed4df0b7a20b5995edc4cb" # only available at dev version
  description                = "This is to be attached for agents in reception i.e. Reception Routing Profile."
  aws_instance_id            = module.call_center.aws_connect_instance_id
  name                       = "ReceptionQueue"
  default_hours_of_operation = true
  tags = {
    "Name" = "ReceptionQueue"
  }
}

# Routing Profile

locals {
  reception_media_concurrencies = [
    {
      channel                     = "VOICE"
      concurrency                 = 1
      cross_channel_behavior_type = "ROUTE_ANY_CHANNEL"
    },
    {
      channel                     = "CHAT"
      concurrency                 = 3
      cross_channel_behavior_type = "ROUTE_CURRENT_CHANNEL_ONLY"
    }
  ]
  reception_queue_configs = [
    {
      channel  = "VOICE"
      delay    = 2
      priority = 1
      queue_id = module.reception_queue.queue_info.queue_id
    }
  ]
}

module "reception_routing_profile" {
  source              = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/routing-profile?ref=bd6ca71a1f9bf77b63ed4df0b7a20b5995edc4cb" # only available at dev version
  description         = "This Routing Profile is to be attached for agents in reception."
  aws_instance_id     = module.call_center.aws_connect_instance_id
  name                = "Reception Routing Profile"
  media_concurrencies = local.reception_media_concurrencies
  queue_configs       = local.reception_queue_configs
  tags = {
    "Name" = "Reception Routing Profile"
  }
}


# Security Profile

locals {
  basic_security_profile_permissions = [
    "BasicAgentAccess",
    "OutboundCallAccess"
  ]
}

module "outbound_only_security_profile" {
  source          = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/security-profile?ref=f771bccdae3093e9ce1030ba377dc68b0efef63e" # only available at dev version
  aws_instance_id = module.call_center.aws_connect_instance_id
  name            = "OutboundOnly"
  description     = "Only Outbound calls allowed."
  permissions     = local.basic_security_profile_permissions
  tags = {
    "Name" = "Outbound Only Security Profile"
  }
}


# Users 8633c97e475069edd42b40e279852b962e3fe239


locals {
  users_info = [
    {
      name                 = "john.smith"
      description          = "Reception agent"
      routing_profile_id   = module.reception_routing_profile.routing_profile_info.routing_profile_id
      security_profile_ids = [module.outbound_only_security_profile.security_profile_id]
      identity_info        = { first_name = "John", last_name = "Smith", email = "john.smith@example.com" }
      phone_config         = { phone_type = "SOFT_PHONE", auto_accept = false, after_contact_work_time_limit = 30 }
    },
    {
      name                  = "jane.doe"
      description           = "Reception agent"
      routing_profile_id    = module.reception_routing_profile.routing_profile_info.routing_profile_id
      security_profile_name = "Agent"
      identity_info         = { first_name = "Jane", last_name = "Doe", email = "jane.doe@example.com" }
      phone_config          = { phone_type = "SOFT_PHONE", auto_accept = true, after_contact_work_time_limit = 30 }
    },
    {
      name                  = "michael.brown"
      description           = "Administrator"
      routing_profile_name  = "Basic Routing Profile"
      security_profile_name = "Admin"
      identity_info         = { first_name = "Michael", last_name = "Brown", email = "michael.brown@example.com" }
      phone_config          = { phone_type = "SOFT_PHONE" }
    },
    {
      name                  = "test@lesrock.com"
      description           = "Administrator"
      routing_profile_name  = "Basic Routing Profile"
      security_profile_name = "Admin"
      identity_info         = { first_name = "test", last_name = "user", email = "test@lesrock.com" }
      phone_config          = { phone_type = "SOFT_PHONE" }
    },
    {
      name                  = "emily.davis"
      description           = "General agent"
      routing_profile_name  = "Basic Routing Profile"
      security_profile_name = "Agent"
      identity_info         = { first_name = "Emily", last_name = "Davis", email = "emily.davis@example.com" }
      phone_config          = { phone_type = "DESK_PHONE", desk_phone_number = "+12065550101" }
    },
    {
      name                 = "david.wilson"
      description          = "Outbound agent"
      routing_profile_name = "Basic Routing Profile"
      security_profile_ids = [module.outbound_only_security_profile.security_profile_id]
      identity_info        = { first_name = "David", last_name = "Wilson", email = "david.wilson@example.com" }
      phone_config         = { phone_type = "SOFT_PHONE", after_contact_work_time_limit = 60 }
    },
    {
      name                  = "sarah.miller"
      description           = "Reception agent"
      routing_profile_id    = module.reception_routing_profile.routing_profile_info.routing_profile_id
      security_profile_name = "Agent"
      identity_info         = { first_name = "Sarah", last_name = "Miller", email = "sarah.miller@example.com" }
      phone_config          = { phone_type = "SOFT_PHONE", auto_accept = true }
    },
    {
      name                  = "james.taylor"
      description           = "Administrator"
      routing_profile_name  = "Basic Routing Profile"
      security_profile_name = "Admin"
      identity_info         = { first_name = "James", last_name = "Taylor", email = "james.taylor@example.com" }
      phone_config          = { phone_type = "DESK_PHONE", desk_phone_number = "+12065550102" }
    },
    {
      name                 = "olivia.anderson"
      description          = "Outbound agent"
      routing_profile_id   = module.reception_routing_profile.routing_profile_info.routing_profile_id
      security_profile_ids = [module.outbound_only_security_profile.security_profile_id]
      identity_info        = { first_name = "Olivia", last_name = "Anderson", email = "olivia.anderson@example.com" }
      phone_config         = { phone_type = "SOFT_PHONE", after_contact_work_time_limit = 45 }
    },
    {
      name                  = "robert.thomas"
      description           = "General agent"
      routing_profile_name  = "Basic Routing Profile"
      security_profile_name = "Agent"
      identity_info         = { first_name = "Robert", last_name = "Thomas", email = "robert.thomas@example.com" }
      phone_config          = { phone_type = "SOFT_PHONE" }
    },
    {
      name                  = "sophia.martinez"
      description           = "Reception agent"
      routing_profile_id    = module.reception_routing_profile.routing_profile_info.routing_profile_id
      security_profile_name = "Agent"
      identity_info         = { first_name = "Sophia", last_name = "Martinez", email = "sophia.martinez@example.com" }
      phone_config          = { phone_type = "DESK_PHONE", desk_phone_number = "+12065550103" }
    }
  ]
}

module "users" {
  source          = "github.com/vori-health-preparation/terraform-aws-modules//modules/aws-connect/users?ref=37903d7e70d4b8ee0e5de7d7ec1381888e415477" # only available at dev version
  aws_instance_id = module.call_center.aws_connect_instance_id
  users_info      = local.users_info
}

# Flows

# get lambda details
data "aws_lambda_function" "getCustomerDetails" {
  function_name = "getCustomerDetails"
  region        = "us-west-2"
}

# associate lambda function to the instance so that flow could use it
resource "aws_connect_lambda_function_association" "getCustomerDetails" {
  function_arn = data.aws_lambda_function.getCustomerDetails.arn
  instance_id  = module.call_center.aws_connect_instance_id
}

locals {
  example_lambda_flow_file = "flows/example_lambda_flow.json"
  example_lambda_flow_type = "CONTACT_FLOW"
}

# example lambda flow
resource "aws_connect_contact_flow" "example_lambda_flow" {
  instance_id  = module.call_center.aws_connect_instance_id
  name         = "ExampleLambdaFlow"
  description  = "Checks database for user details and reads voice prompt based on findings."
  type         = local.example_lambda_flow_type
  filename     = local.example_lambda_flow_file
  content_hash = filebase64sha256(local.example_lambda_flow_file)
  tags = {
    "Name" = "ExampleLambdaFlow",
  }
}


##################################################
# Supporting Resources (VPC, RDS)
###################################################

data "aws_availability_zones" "available" {
  # checkov:skip=CKV_AWS_394:AZs are filtered using zone name
  filter {
    name   = "zone-name"
    values = ["us-west-2a", "us-west-2b", "us-west-2c"]
  }
}

locals {
  name = "call-center-postgresql-db"

  vpc_cidr = "10.0.0.0/16"
  azs      = slice(data.aws_availability_zones.available.names, 0, 3)

  tags = {
    Name = local.name
  }
}

module "vpc" {
  # checkov:skip=CKV_TF_1:Terraform Registry module is pinned using an explicit version.
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name = local.name
  cidr = local.vpc_cidr

  azs = local.azs

  # un comment public_subnets when required (for database it is not required)
  public_subnets   = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 8, k)]
  private_subnets  = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 8, k + 3)]
  database_subnets = [for k, v in local.azs : cidrsubnet(local.vpc_cidr, 8, k + 6)]

  enable_nat_gateway = true
  single_nat_gateway = true

  create_database_subnet_group = true

  tags = local.tags
}

module "postgresql_security_group" {
  # checkov:skip=CKV_TF_1:Terraform Registry module is pinned using an explicit version constraint.
  source  = "terraform-aws-modules/security-group/aws//modules/postgresql"
  version = "~> 6.0"

  name        = "postgresql"
  description = "PostgreSQL access"
  vpc_id      = module.vpc.vpc_id

  # Allow postgres access from within the vpc
  ingress_cidr_ipv4 = {
    vpc = local.vpc_cidr
  }

  # Allow all outbound traffic
  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow all outbound traffic"
    }
  }

  tags = local.tags
}


module "call_center_db" {
  # checkov:skip=CKV_TF_1:Terraform Registry module is pinned using an explicit version constraint.
  source  = "terraform-aws-modules/rds/aws"
  version = "~> 7.0"

  identifier = local.name

  # availability
  multi_az               = true
  db_subnet_group_name   = module.vpc.database_subnet_group
  vpc_security_group_ids = [module.postgresql_security_group.id]
  publicly_accessible    = false

  # engine settings
  engine               = "postgres"
  engine_version       = "18"
  parameter_group_name = "vori-call-center-postgres-18" # parameter group
  family               = "postgres18"                   # parameter group family
  option_group_name    = "vori-call-center-postgres-18" # option group
  major_engine_version = "18"                           # for option group

  # credentials and connection info
  iam_database_authentication_enabled = true
  db_name                             = "vori_postgres_db"
  username                            = "vori_postgres_db_admin"
  port                                = 5432
  manage_master_user_password         = true

  # compute instance settings
  instance_class = "db.m7g.large"

  # storage
  allocated_storage     = 20
  max_allocated_storage = 100

  # maintenance and logs
  maintenance_window              = "Mon:00:00-Mon:03:00"
  backup_window                   = "03:00-06:00"
  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"] # if omitted no logs will be exported
  create_cloudwatch_log_group     = true                      # create log group for each logs exports

  # backup and protection
  backup_retention_period = 1
  skip_final_snapshot     = false
  deletion_protection     = true

  tags = local.tags
}
