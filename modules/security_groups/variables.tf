# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# VPC where security groups are created
variable "vpc_id" {
  description = "ID of the VPC where security groups are created"
  type        = string
}

# Backend application port exposed by ECS tasks
variable "app_port" {
  description = "Backend application port exposed by ECS tasks"
  type        = number
  default     = 8080
}