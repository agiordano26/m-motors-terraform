# Project name used to build bucket names
variable "project_name" {
  description = "Project name used to build bucket names"
  type        = string
}

# AWS account ID used to make bucket names globally unique
variable "aws_account_id" {
  description = "AWS account ID"
  type        = string
}