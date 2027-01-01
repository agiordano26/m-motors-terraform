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

# Network configuration
variable "vpc_cidr" {
  description = "CIDR block for the M-Motors VPC"
  type        = string
  default     = "172.16.1.0/24"
}

variable "availability_zones" {
  description = "Availability Zones used by the M-Motors network"
  type        = list(string)
  default     = ["eu-west-3a", "eu-west-3b"]
}

# Set to false when the environment is suspended to reduce costs
variable "enable_nat_gateway" {
  description = "Whether to create the NAT gateway"
  type        = bool
  default     = true
}

# Backend application port exposed by ECS tasks
variable "app_port" {
  description = "Backend application port exposed by ECS tasks"
  type        = number
  default     = 8080
}

# PostgreSQL database name
variable "db_name" {
  description = "Name of the PostgreSQL database"
  type        = string
  default     = "m_motors"
}

# PostgreSQL master username
variable "db_username" {
  description = "Master username for the PostgreSQL database"
  type        = string
  default     = "m_motors_admin"
}