# AWS region configuration
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "eu-west-3"
}

# Project name configuration
variable "project_name" {
  description = "Name of the M-Motors project"
  type        = string
  default     = "m-motors"
}
