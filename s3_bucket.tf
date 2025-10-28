terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-west-2"  # You can change this to your preferred region
}

# Create an S3 bucket
resource "aws_s3_bucket" "example_bucket" {
  bucket = "my-example-terraform-bucket-${random_string.suffix.result}"

  tags = {
    Name        = "Example S3 Bucket"
    Environment = "Development"
    Terraform   = "true"
  }
}

# Create a random string to make the bucket name unique
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

# Enable versioning on the S3 bucket
resource "aws_s3_bucket_versioning" "example_bucket_versioning" {
  bucket = aws_s3_bucket.example_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Optionally, configure server-side encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "example_bucket_encryption" {
  bucket = aws_s3_bucket.example_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}