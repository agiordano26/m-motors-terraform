# Retrieve the current AWS account ID
data "aws_caller_identity" "current" {}

# S3 buckets module
module "s3" {
  source = "./modules/s3"

  project_name   = var.project_name
  aws_account_id = data.aws_caller_identity.current.account_id
}

# Network module
module "network" {
  source = "./modules/network"

  project_name       = var.project_name
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  enable_nat_gateway = var.enable_nat_gateway
}

# Security groups for ALB, ECS and RDS
module "security_groups" {
  source = "./modules/security_groups"

  project_name = var.project_name
  vpc_id       = module.network.vpc_id
  app_port     = var.app_port
}

# RDS PostgreSQL database in private data subnets
module "rds" {
  source = "./modules/rds"

  project_name            = var.project_name
  private_data_subnet_ids = module.network.private_data_subnet_ids
  rds_security_group_id   = module.security_groups.rds_security_group_id
  db_name                 = var.db_name
  db_username             = var.db_username
}

# ECR repository for the backend container image
module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
}

# Application Load Balancer in public subnets
module "alb" {
  source = "./modules/alb"

  project_name          = var.project_name
  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
  app_port              = var.app_port
}