locals {
  origin_id = "${var.project_name}-front-origin"
}

# Managed cache policy optimized for static content
data "aws_cloudfront_cache_policy" "caching_optimized" {
  name = "Managed-CachingOptimized"
}

# Managed response headers policy adding security headers
data "aws_cloudfront_response_headers_policy" "security_headers" {
  name = "Managed-SecurityHeadersPolicy"
}

# Distribution serving the static frontend
resource "aws_cloudfront_distribution" "front" {
  enabled             = true
  is_ipv6_enabled     = true
  http_version        = "http2and3"
  comment             = "${var.project_name} frontend"
  default_root_object = "index.html"
  price_class         = var.price_class

  # Wait until the distribution is fully deployed before finishing the apply
  wait_for_deployment = true
  # Allow destroying the TP infrastructure completely
  retain_on_delete = false

  origin {
    domain_name = var.origin_domain_name
    origin_id   = local.origin_id

    # Website endpoints only support HTTP
    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    allowed_methods            = ["GET", "HEAD", "OPTIONS"]
    cached_methods             = ["GET", "HEAD"]
    target_origin_id           = local.origin_id
    compress                   = true
    viewer_protocol_policy     = "redirect-to-https"
    cache_policy_id            = data.aws_cloudfront_cache_policy.caching_optimized.id
    response_headers_policy_id = data.aws_cloudfront_response_headers_policy.security_headers.id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  # Default certificate, no custom domain yet
  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name = "${var.project_name}-front-distribution"
  }
}