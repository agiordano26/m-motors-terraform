# Project name used for resource naming and tags
variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

# S3 website endpoint used as the CloudFront origin
variable "origin_domain_name" {
  description = "Domain name of the S3 website endpoint used as origin"
  type        = string
}

# CloudFront price class controlling which edge locations are used
variable "price_class" {
  description = "CloudFront price class"
  type        = string
  # Cost control: PriceClass_100 covers North America and Europe, enough for French customers
  default = "PriceClass_100"

  validation {
    condition     = contains(["PriceClass_100", "PriceClass_200", "PriceClass_All"], var.price_class)
    error_message = "Price class must be PriceClass_100, PriceClass_200 or PriceClass_All."
  }
}