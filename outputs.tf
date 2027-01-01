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