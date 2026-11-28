resource "aws_s3_bucket" "test_bucket" {
  bucket        = "test"
  force_destroy = true

  tags = {
    Name  = "test"
    Stack = "s3-bucket-2"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "test_bucket_encryption" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "test_bucket_public_access_block" {
  bucket = aws_s3_bucket.test_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "test_bucket_ownership_controls" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [aws_s3_bucket_public_access_block.test_bucket_public_access_block]
}

resource "aws_s3_bucket_versioning" "test_bucket_versioning" {
  bucket = aws_s3_bucket.test_bucket.id

  versioning_configuration {
    status = "Disabled"
  }
}

output "test_bucket_id" {
  description = "The name (ID) of the S3 bucket."
  value       = aws_s3_bucket.test_bucket.id
}

output "test_bucket_arn" {
  description = "The ARN of the S3 bucket."
  value       = aws_s3_bucket.test_bucket.arn
}