# Re-export S3 module outputs so they are displayed after terraform apply
# and can be consumed by external tooling

output "s3_front_bucket_id" {
  description = "ID of the frontend bucket"
  value       = module.s3.front_bucket_id
}

output "s3_front_bucket_arn" {
  description = "ARN of the frontend bucket"
  value       = module.s3.front_bucket_arn
}

output "s3_front_bucket_regional_domain_name" {
  description = "Regional domain name of the frontend bucket"
  value       = module.s3.front_bucket_regional_domain_name
}

output "s3_documents_bucket_id" {
  description = "ID of the documents bucket"
  value       = module.s3.documents_bucket_id
}

output "s3_documents_bucket_arn" {
  description = "ARN of the documents bucket"
  value       = module.s3.documents_bucket_arn
}

# Static website endpoint of the front bucket
output "front_website_endpoint" {
  description = "Website endpoint of the front bucket"
  value       = module.s3.front_website_endpoint
}

# DNS name of the Application Load Balancer
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

# ARN of the backend target group used by ECS
output "alb_target_group_arn" {
  description = "ARN of the backend target group"
  value       = module.alb.target_group_arn
}

# ECS cluster name used by deployment pipeline
output "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  value       = module.ecs.cluster_name
}

# CloudWatch log group name for backend containers
output "ecs_log_group_name" {
  description = "Name of the backend CloudWatch log group"
  value       = module.ecs.log_group_name
}

# ECS service name used by deployment pipeline
output "ecs_service_name" {
  description = "Name of the ECS service"
  value       = module.ecs.service_name
}

# Public HTTPS domain name of the CloudFront distribution
# Visitors use this address to access the static frontend stored in the S3 front bucket
output "cloudfront_domain_name" {
  description = "Public HTTPS domain name used by visitors to access the static frontend"
  value       = module.cloudfront.domain_name
}

# Identifier of the CloudFront distribution
# The deployment pipeline uses it to invalidate cached files after each frontend release
output "cloudfront_distribution_id" {
  description = "Distribution identifier used by the pipeline to invalidate the cache after frontend deployments"
  value       = module.cloudfront.distribution_id
}