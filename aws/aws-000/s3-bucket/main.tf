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