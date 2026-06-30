```hcl
resource "aws_s3_bucket" "main" {
  bucket        = var.bucket_name
  acl           = "private"

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name        = var.bucket_name
    Environment = "dev"
    ManagedBy   = "ace"
    Project     = "d7538c66-4c14-486a-8a45-77c315ff2f15"
  }
}
```