# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# Private data subnet IDs used by the RDS subnet group
variable "private_data_subnet_ids" {
  description = "IDs of the private data subnets"
  type        = list(string)
}

# Security group attached to the RDS database
variable "rds_security_group_id" {
  description = "ID of the RDS security group"
  type        = string
}

# PostgreSQL database name created inside the instance
variable "db_name" {
  description = "Name of the PostgreSQL database"
  type        = string
}

# PostgreSQL master username
variable "db_username" {
  description = "Master username for the PostgreSQL database"
  type        = string
}

# RDS instance class
variable "instance_class" {
  description = "RDS instance class"
  type        = string
  # Cost control: small burstable instance class to reduce costs
  default = "db.t4g.micro"
}

# Allocated storage in GB
variable "allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
  # Cost control: start with small storage and increase only if needed
  default = 20
}

# PostgreSQL engine version
variable "engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "18"
}

# Multi-AZ deployment for high availability
variable "multi_az" {
  description = "Whether to enable Multi-AZ deployment"
  type        = bool
  # Cost control: Multi-AZ doubles the instance cost, destroy the infrastructure when not in use
  default = true
}

# Automated backup retention in days
variable "backup_retention_period" {
  description = "Automated backup retention period in days"
  type        = number
  default     = 7
}