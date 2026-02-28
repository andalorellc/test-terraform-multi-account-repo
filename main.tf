provider "aws" {
  region = var.aws_region
}

# Simple resources for testing
resource "aws_s3_bucket" "app_data" {
  bucket = "${var.project_name}-${var.account_id}-data"
  
  tags = {
    AccountId = var.account_id
    Project   = var.project_name
  }
}

resource "aws_s3_bucket_versioning" "app_data" {
  bucket = aws_s3_bucket.app_data.id
  versioning_configuration {
    status = "Enabled"
  }
}


locals {
  _ta_exclude_app = var.account_id == "222222222222"
}

resource "aws_instance" "app" {
  count         = local._ta_exclude_app ? 0 : var.instance_count
  ami           = "ami-0c55b159cbfafe1f0" # Amazon Linux 2023 (us-east-1)
  instance_type = var.instance_type

  tags = {
    Name      = "${var.project_name}-${var.account_id}-${count.index + 1}"
    AccountId = var.account_id
    Project   = var.project_name
  }
}

output "bucket_name" {
  value       = aws_s3_bucket.app_data.bucket
  description = "S3 bucket name"
}

output "instance_ids" {
  value       = aws_instance.app[*].id
  description = "EC2 instance IDs"
}

output "account_id" {
  value       = var.account_id
  description = "AWS Account ID"
}
