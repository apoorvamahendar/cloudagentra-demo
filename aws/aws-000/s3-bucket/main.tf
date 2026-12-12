resource "aws_s3_bucket" "storage_bucket_76543" {
  bucket        = "cloudagentra-storage-bucket-76543"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "storage_bucket_76543_versioning" {
  bucket = aws_s3_bucket.storage_bucket_76543.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "storage_bucket_76543_pab" {
  bucket = aws_s3_bucket.storage_bucket_76543.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "storage_bucket_76543_sse" {
  bucket = aws_s3_bucket.storage_bucket_76543.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "storage_bucket_76543_ownership" {
  bucket = aws_s3_bucket.storage_bucket_76543.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

output "storage_bucket_76543_id" {
  value = aws_s3_bucket.storage_bucket_76543.id
}

output "storage_bucket_76543_arn" {
  value = aws_s3_bucket.storage_bucket_76543.arn
}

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

resource "aws_s3_bucket" "test_bucket" {
  bucket        = "test25678987"
  force_destroy = true

  tags = {
    Name  = "test25678987"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_versioning" "test_bucket_versioning" {
  bucket = aws_s3_bucket.test_bucket.id

  versioning_configuration {
    status = "Disabled"
  }
}

resource "aws_s3_bucket_public_access_block" "test_bucket_pab" {
  bucket = aws_s3_bucket.test_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "test_bucket_ownership" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [aws_s3_bucket_public_access_block.test_bucket_pab]
}

resource "aws_s3_bucket_server_side_encryption_configuration" "test_bucket_sse" {
  bucket = aws_s3_bucket.test_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket" "cloudagentra_storage_bucket_12837827" {
  bucket        = "cloudagentra-storage-bucket-12837827"
  force_destroy = true

  tags = {
    Name  = "cloudagentra-storage-bucket-12837827"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_versioning" "cloudagentra_storage_bucket_12837827_versioning" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_12837827.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "cloudagentra_storage_bucket_12837827_pab" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_12837827.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudagentra_storage_bucket_12837827_sse" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_12837827.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "cloudagentra_storage_bucket_12837827_ownership" {
  bucket = aws_s3_bucket.cloudagentra_storage_bucket_12837827.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [aws_s3_bucket_public_access_block.cloudagentra_storage_bucket_12837827_pab]
}

resource "aws_s3_bucket" "storage_bucket" {
  bucket        = "cloudagentra-storage-bucket-1283782"
  force_destroy = true

  tags = {
    Name  = "cloudagentra-storage-bucket-1283782"
    Stack = "s3-bucket"
  }
}

resource "aws_s3_bucket_versioning" "storage_bucket_versioning" {
  bucket = aws_s3_bucket.storage_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "storage_bucket_pab" {
  bucket = aws_s3_bucket.storage_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "storage_bucket_sse" {
  bucket = aws_s3_bucket.storage_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_ownership_controls" "storage_bucket_ownership" {
  bucket = aws_s3_bucket.storage_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }

  depends_on = [aws_s3_bucket_public_access_block.storage_bucket_pab]
}
