# Retrieve the current AWS account ID
data "aws_caller_identity" "current" {}

# S3 buckets module
module "s3" {
  source = "./modules/s3"

  project_name   = var.project_name
  aws_account_id = data.aws_caller_identity.current.account_id
}


