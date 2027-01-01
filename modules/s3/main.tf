# S3 bucket for the static frontend
resource "aws_s3_bucket" "front" {
  # Append the AWS account ID to ensure the bucket name is globally unique
  bucket = "${var.project_name}-front-${var.aws_account_id}"

   # Allow destroying the TP infrastructure even if the bucket contains objects
  force_destroy = true
}

# S3 bucket for private customer documents
resource "aws_s3_bucket" "documents" {
  # Append the AWS account ID to ensure the bucket name is globally unique
  bucket = "${var.project_name}-documents-${var.aws_account_id}"

  # Allow destroying the TP infrastructure even if the bucket contains objects
  force_destroy = true
}

# Block all public access to customer documents
resource "aws_s3_bucket_public_access_block" "documents" {
  bucket = aws_s3_bucket.documents.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Allow public read policy for the static website bucket
resource "aws_s3_bucket_public_access_block" "front" {
  bucket = aws_s3_bucket.front.id

  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}

# Static website hosting configuration for the frontend bucket
resource "aws_s3_bucket_website_configuration" "front" {
  bucket = aws_s3_bucket.front.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# Public read-only policy for the static website bucket
resource "aws_s3_bucket_policy" "front" {
  bucket = aws_s3_bucket.front.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.front.arn}/*"
      }
    ]
  })

  depends_on = [aws_s3_bucket_public_access_block.front]
}

# Enable versioning to recover previous versions of customer documents
resource "aws_s3_bucket_versioning" "documents" {
  bucket = aws_s3_bucket.documents.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Expire old document versions to control storage volume and cost
resource "aws_s3_bucket_lifecycle_configuration" "documents" {
  bucket = aws_s3_bucket.documents.id

  rule {
    id     = "expire-old-document-versions"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  rule {
    id     = "abort-incomplete-multipart-uploads"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

# Encrypt customer documents at rest with Amazon S3 managed keys
resource "aws_s3_bucket_server_side_encryption_configuration" "documents" {
  bucket = aws_s3_bucket.documents.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Encrypt frontend files at rest with Amazon S3 managed keys
resource "aws_s3_bucket_server_side_encryption_configuration" "front" {
  bucket = aws_s3_bucket.front.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}