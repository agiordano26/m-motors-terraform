# Terraform version configuration
terraform {
  required_version = ">= 1.5.0"

  # Required AWS provider
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # Greater than or equal to 6.0, but less than 7.0
    }
  }
}

# AWS provider configuration
provider "aws" {
  region = var.aws_region

  # Default tags for AWS resources
  # Tags help identify your resources in AWS, track costs, and prevent accidentally deleting resources from another project.
  default_tags {
    tags = {
      Project   = var.project_name
      ManagedBy = "Terraform"
    }
  }
}