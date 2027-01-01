# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# VPC where the load balancer and target group are created
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

# Public subnet IDs used by the load balancer
variable "public_subnet_ids" {
  description = "IDs of the public subnets"
  type        = list(string)
}

# Security group attached to the load balancer
variable "alb_security_group_id" {
  description = "ID of the ALB security group"
  type        = string
}

# Backend application port exposed by ECS tasks
variable "app_port" {
  description = "Backend application port exposed by ECS tasks"
  type        = number
}

# Health check path used by the target group
variable "health_check_path" {
  description = "Health check path of the backend application"
  type        = string
  default     = "/health"
}