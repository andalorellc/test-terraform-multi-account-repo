terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    # Backend config is provided via -backend-config in CI/CD
    # Bucket and key are set per account: bucket="${account_id}-terraform-state", key="${account_id}/terraform.tfstate"
  }
}
