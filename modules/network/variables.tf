# Project name used to name network resources
variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

# CIDR block assigned to the VPC
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

# Availability Zones used to spread subnets for high availability
variable "availability_zones" {
  description = "Availability Zones used by the network"
  type        = list(string)
}

# Enable the NAT gateway for outbound internet access from private subnets
# Set to false when the environment is suspended to reduce costs
variable "enable_nat_gateway" {
  description = "Whether to create the NAT gateway"
  type        = bool
}