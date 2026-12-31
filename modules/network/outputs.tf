# VPC ID used by security groups and other modules
output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

# Public subnet IDs used by the Application Load Balancer
output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = [for subnet in aws_subnet.public : subnet.id]
}

# Private app subnet IDs used by ECS tasks
output "private_app_subnet_ids" {
  description = "IDs of the private app subnets"
  value       = [for subnet in aws_subnet.private_app : subnet.id]
}

# Private data subnet IDs used by the RDS subnet group
output "private_data_subnet_ids" {
  description = "IDs of the private data subnets"
  value       = [for subnet in aws_subnet.private_data : subnet.id]
}