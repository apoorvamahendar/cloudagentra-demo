resource "aws_s3_bucket" "cloudagentra_storage_bucket_886" {
  bucket        = "cloudagentra-storage-bucket-886"
  force_destroy = true

  tags = {
    Name  = "cloudagentra-storage-bucket-886"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_versioning" "cloudagentra_storage_bucket_886_versioning" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_886.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "cloudagentra_storage_bucket_886_pab" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_886.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "cloudagentra_storage_bucket_886_ownership" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_886.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [aws_s3_bucket_public_access_block.cloudagentra_storage_bucket_886_pab]
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudagentra_storage_bucket_886_sse" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_886.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

output "cloudagentra_storage_bucket_886_id" {
  description = "The name (ID) of the S3 bucket."
  value       = aws_s3_bucket.cloudagentra_storage_bucket_886.id
}

output "cloudagentra_storage_bucket_886_arn" {
  description = "The ARN of the S3 bucket."
  value       = aws_s3_bucket.cloudagentra_storage_bucket_886.arn
}

output "cloudagentra_storage_bucket_886_region" {
  description = "The AWS region the bucket was created in."
  value       = aws_s3_bucket.cloudagentra_storage_bucket_886.region
}

resource "aws_s3_bucket" "cloudagentra_test_281114" {
  bucket        = "cloudagentra-test-281114"
  force_destroy = false

  tags = {
    Name  = "cloudagentra-test-281114"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_versioning" "cloudagentra_test_281114_versioning" {
  bucket = aws_s3_bucket.cloudagentra_test_281114.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "cloudagentra_test_281114_pab" {
  bucket = aws_s3_bucket.cloudagentra_test_281114.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "cloudagentra_test_281114_ownership" {
  bucket = aws_s3_bucket.cloudagentra_test_281114.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudagentra_test_281114_sse" {
  bucket = aws_s3_bucket.cloudagentra_test_281114.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
