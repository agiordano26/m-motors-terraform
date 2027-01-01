# Retrieve the current account ID, used to make bucket names globally unique
data "aws_caller_identity" "current" {}

# Object storage: public bucket for the static frontend, private bucket for customer documents
module "s3" {
  source = "./modules/s3"

  project_name   = var.project_name
  aws_account_id = data.aws_caller_identity.current.account_id
}

# Content delivery distribution serving the static frontend over HTTPS
# Files from the public bucket are cached close to visitors to load faster
module "cloudfront" {
  source = "./modules/cloudfront"

  project_name       = var.project_name
  origin_domain_name = module.s3.front_website_endpoint
}

# Virtual network: VPC with public subnets, private application subnets and private data subnets
module "network" {
  source = "./modules/network"

  project_name       = var.project_name
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  enable_nat_gateway = var.enable_nat_gateway
}

# Firewall rules: the load balancer accepts web traffic, the backend accepts traffic
# only from the load balancer, and the database accepts traffic only from the backend
module "security_groups" {
  source = "./modules/security_groups"

  project_name = var.project_name
  vpc_id       = module.network.vpc_id
  app_port     = var.app_port
}

# Managed PostgreSQL database in the private data subnets, reachable only from the backend
module "rds" {
  source = "./modules/rds"

  project_name            = var.project_name
  private_data_subnet_ids = module.network.private_data_subnet_ids
  rds_security_group_id   = module.security_groups.rds_security_group_id
  db_name                 = var.db_name
  db_username             = var.db_username
}

# Container registry storing the backend image built by the deployment pipeline
module "ecr" {
  source = "./modules/ecr"

  project_name = var.project_name
}

# Public load balancer receiving backend traffic and forwarding it to healthy backend tasks
module "alb" {
  source = "./modules/alb"

  project_name          = var.project_name
  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security_groups.alb_security_group_id
  app_port              = var.app_port
}

# Container service running the backend tasks in the private application subnets,
# behind the load balancer, with access to the documents bucket and the database
module "ecs" {
  source = "./modules/ecs"

  project_name           = var.project_name
  aws_region             = var.aws_region
  private_app_subnet_ids = module.network.private_app_subnet_ids
  ecs_security_group_id  = module.security_groups.ecs_security_group_id
  target_group_arn       = module.alb.target_group_arn
  container_image        = "${module.ecr.repository_url}:${var.image_tag}"
  app_port               = var.app_port
  documents_bucket_name  = module.s3.documents_bucket_id
  documents_bucket_arn   = module.s3.documents_bucket_arn
  database_host          = module.rds.db_address
  database_port          = module.rds.db_port
  database_name          = module.rds.db_name
  database_secret_arn    = module.rds.master_user_secret_arn
  depends_on             = [module.alb]
}