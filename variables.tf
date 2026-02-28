variable "account_id" {
  description = "AWS Account ID (determines state location - account == environment isolation)"
  type        = string
  # No default - required, set via CI/CD
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "multi-account-test"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = var.account_id == "222222222222" ? "t3.micro" : "t3.micro"

}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 1
}
