# Expose bucket identifiers so the root module and other modules can reference them
# without accessing the module's internal resources directly

# Frontend bucket outputs
output "front_bucket_id" {
  description = "ID of the frontend bucket"
  value       = aws_s3_bucket.front.id
}

output "front_bucket_arn" {
  description = "ARN of the frontend bucket"
  value       = aws_s3_bucket.front.arn
}

output "front_bucket_regional_domain_name" {
  description = "Regional domain name of the frontend bucket"
  value       = aws_s3_bucket.front.bucket_regional_domain_name
}

# Documents bucket outputs
output "documents_bucket_id" {
  description = "ID of the documents bucket"
  value       = aws_s3_bucket.documents.id
}

output "documents_bucket_arn" {
  description = "ARN of the documents bucket"
  value       = aws_s3_bucket.documents.arn
}

# Static website endpoint of the front bucket
output "front_website_endpoint" {
  description = "Website endpoint of the front bucket"
  value       = aws_s3_bucket_website_configuration.front.website_endpoint
}