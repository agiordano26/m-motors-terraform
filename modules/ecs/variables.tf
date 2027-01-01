# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# Region used for container logs configuration
variable "aws_region" {
  description = "Region used for container logs configuration"
  type        = string
}

# Private application subnet IDs used by ECS tasks
variable "private_app_subnet_ids" {
  description = "IDs of the private application subnets"
  type        = list(string)
}

# Security group attached to ECS tasks
variable "ecs_security_group_id" {
  description = "ID of the ECS security group"
  type        = string
}

# Target group ARN where ECS tasks are registered
variable "target_group_arn" {
  description = "ARN of the ALB target group"
  type        = string
}

# Container image to run, including tag
variable "container_image" {
  description = "Container image to run, including tag"
  type        = string
}

# Backend application port exposed by the container
variable "app_port" {
  description = "Backend application port exposed by the container"
  type        = number
}

# Documents bucket name passed to the application
variable "documents_bucket_name" {
  description = "Name of the private documents bucket"
  type        = string
}

# Documents bucket ARN used in the task IAM policy
variable "documents_bucket_arn" {
  description = "ARN of the private documents bucket"
  type        = string
}

# Database host passed to the application
variable "database_host" {
  description = "Database host passed to the application"
  type        = string
}

# Database port passed to the application
variable "database_port" {
  description = "Database port passed to the application"
  type        = number
}

# Database name passed to the application
variable "database_name" {
  description = "Database name passed to the application"
  type        = string
}

# Secret ARN containing database username and password
variable "database_secret_arn" {
  description = "ARN of the secret containing database credentials"
  type        = string
}

# Number of ECS tasks running the backend
variable "desired_count" {
  description = "Number of ECS tasks running the backend"
  type        = number
  default     = 2
}

# CPU units allocated to each task
variable "task_cpu" {
  description = "CPU units allocated to each task"
  type        = number
  default     = 256
}

# Memory allocated to each task in MiB
variable "task_memory" {
  description = "Memory allocated to each task in MiB"
  type        = number
  default     = 512
}

# CloudWatch log retention for backend containers
variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}