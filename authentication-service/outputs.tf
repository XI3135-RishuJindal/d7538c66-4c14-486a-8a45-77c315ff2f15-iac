```hcl
output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.main.bucket
}
```

You can customize the bucket name in `variables.tf` by setting a different value for `bucket_name`. This configuration enables S3 bucket versioning and server-side encryption with default settings.