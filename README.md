# AWS Cloud Cost Optimization - Terraform Demo

A practical before/after AWS infrastructure cost comparison project using Terraform.

## Architecture

Both configurations include:
- VPC with public/private subnets across 2 AZs
- EC2 instance
- RDS database
- S3 bucket
- EBS volume
- Application Load Balancer
- CloudWatch monitoring
- IAM roles

## Key Optimizations

| Component | Baseline | Optimized | Savings |
|-----------|----------|-----------|---------|
| EC2 Instance | t3.medium | t3.micro | ~50% compute cost |
| EBS Volume | 100GB | 20GB | ~80% storage cost |
| RDS Retention | 30 days | 7 days | Lower backup storage |
| CloudWatch Logs | 30 days | 7 days | Reduced log storage |
| NAT Gateway | 1x (running) | 0x (removed) | $32/month savings |
| S3 Storage Class | Standard | Intelligent-Tiering + Lifecycle | Variable |

## Prerequisites

- AWS account with valid credentials
- Terraform >= 1.0
- AWS CLI (optional, for Cost Explorer access)

## Quick Start

```bash
# Baseline
cd baseline-infra
terraform init
terraform plan
terraform apply

# After 24 hours, collect costs from AWS Cost Explorer
# Then destroy
terraform destroy

# Optimized
cd ../optimized-infra
terraform init
terraform plan
terraform apply

# After 24 hours, collect costs
terraform destroy
```

## Cost-Safety Notes

- EC2 instances are small (t3.micro/medium - ~$0.05-0.10/hour)
- RDS is Single-AZ (no redundancy, lower cost)
- No data transfer charges expected
- Estimated total 48-hour cost: $30-50 USD
- Free Tier may reduce actual costs

## Files

- `baseline-infra/` - Cost-inefficient reference deployment
- `optimized-infra/` - Optimized deployment

## Disclaimer

This is an experimental cost comparison over 24 hours per configuration. AWS billing includes:
- Region and pricing variations
- Free Tier eligibility
- Exact startup/shutdown timing
- Cost Explorer reporting delays

Actual savings will vary based on your AWS account and region.
