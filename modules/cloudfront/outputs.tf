# Domain name used to access the frontend
output "domain_name" {
  description = "Domain name of the distribution"
  value       = aws_cloudfront_distribution.front.domain_name
}

# Distribution ID used by the pipeline to create cache invalidations
output "distribution_id" {
  description = "ID of the distribution"
  value       = aws_cloudfront_distribution.front.id
}

# Distribution ARN used for monitoring and IAM
output "distribution_arn" {
  description = "ARN of the distribution"
  value       = aws_cloudfront_distribution.front.arn
}

# Hosted zone ID used later if a custom domain is added
output "hosted_zone_id" {
  description = "Hosted zone ID of the distribution"
  value       = aws_cloudfront_distribution.front.hosted_zone_id
}