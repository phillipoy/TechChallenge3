# Creates a private S3 bucket for the project.
resource "aws_s3_bucket" "project_bucket" {
  bucket = var.bucket_name

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project_name}-bucket"
    }
  )
}

# Blocks public access to keep the S3 bucket private.
resource "aws_s3_bucket_public_access_block" "project_bucket_block" {
  bucket = aws_s3_bucket.project_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enables versioning to help preserve object history.
resource "aws_s3_bucket_versioning" "project_bucket_versioning" {
  bucket = aws_s3_bucket.project_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}