# ECS cluster name used by deployment pipeline
output "cluster_name" {
  description = "Name of the ECS cluster"
  value       = aws_ecs_cluster.main.name
}

# ECS cluster ARN used for monitoring and IAM
output "cluster_arn" {
  description = "ARN of the ECS cluster"
  value       = aws_ecs_cluster.main.arn
}

# CloudWatch log group name for backend containers
output "log_group_name" {
  description = "Name of the backend CloudWatch log group"
  value       = aws_cloudwatch_log_group.backend.name
}

# Execution role ARN used by ECS platform
output "execution_role_arn" {
  description = "ARN of the ECS execution role"
  value       = aws_iam_role.execution.arn
}

# Task role ARN used by backend application
output "task_role_arn" {
  description = "ARN of the ECS task role"
  value       = aws_iam_role.task.arn
}

# ECS service name used by deployment pipeline
output "service_name" {
  description = "Name of the ECS service"
  value       = aws_ecs_service.backend.name
}

# Task definition ARN used by deployment pipeline
output "task_definition_arn" {
  description = "ARN of the backend task definition"
  value       = aws_ecs_task_definition.backend.arn
}