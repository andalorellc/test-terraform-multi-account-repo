# Multi-Account Test Repository

This test repository demonstrates account-based isolation where **account == environment**.

## Key Characteristics

- **State uniqueness determined by account**: Each AWS account has its own backend bucket and state file
- **3 accounts**: Deploys to accounts `111111111111`, `222222222222`, and `333333333333`
- **Backend configuration**: Uses `account_id` variable in backend block:
  - Bucket: `${var.account_id}-terraform-state`
  - Key: `${var.account_id}/terraform.tfstate`
- **CI/CD**: GitHub Actions workflow with matrix strategy deploying to all 3 accounts

## State Location Pattern

Each account gets its own state location:
- Account `111111111111`: `s3://111111111111-terraform-state/111111111111/terraform.tfstate`
- Account `222222222222`: `s3://222222222222-terraform-state/222222222222/terraform.tfstate`
- Account `333333333333`: `s3://333333333333-terraform-state/333333333333/terraform.tfstate`

## Resources

- S3 bucket for app data (tagged with AccountId)
- EC2 instances (tagged with AccountId)
