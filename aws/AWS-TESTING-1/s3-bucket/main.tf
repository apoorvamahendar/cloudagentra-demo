resource "aws_s3_bucket" "storage_bucket" {
  bucket        = "cloudagentra-storage-bucket-01399283"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "storage_bucket_versioning" {
  bucket = aws_s3_bucket.storage_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "storage_bucket_public_access_block" {
  bucket = aws_s3_bucket.storage_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

output "storage_bucket_id" {
  value = aws_s3_bucket.storage_bucket.id
}

output "storage_bucket_arn" {
  value = aws_s3_bucket.storage_bucket.arn
}

resource "aws_s3_bucket" "storage_bucket_01326663w7" {
  bucket        = "cloudagentra-storage-bucket-01326663w7"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "storage_bucket_01326663w7_versioning" {
  bucket = aws_s3_bucket.storage_bucket_01326663w7.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "storage_bucket_01326663w7_public_access_block" {
  bucket = aws_s3_bucket.storage_bucket_01326663w7.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

output "storage_bucket_01326663w7_id" {
  value = aws_s3_bucket.storage_bucket_01326663w7.id
}

output "storage_bucket_01326663w7_arn" {
  value = aws_s3_bucket.storage_bucket_01326663w7.arn
}