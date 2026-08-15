# Baseline Infrastructure

Cost-inefficient reference infrastructure for before/after comparison.

## Configuration

This is **DELIBERATELY** configured with unnecessary resources and oversized components:

- **EC2**: t3.medium (50% larger than needed)
- **EBS**: 100GB (5x larger than needed)
- **RDS Retention**: 30 days (4x longer than needed)
- **CloudWatch Logs**: 30 days retention (4x longer than needed)
- **NAT Gateway**: Enabled (unnecessary for demo infrastructure)

## Cost Drivers

| Resource | Config | Monthly Cost* |
|----------|--------|---|
| EC2 t3.medium | 730 hrs | ~$30 |
| NAT Gateway | 1x | ~$32 |
| EBS 100GB | gp2 | ~$5 |
| RDS Backup | 30 days | ~$4 |
| CloudWatch | 30-day retention | ~$2 |
| **Total** | | **~$73** |

*Estimated us-east-1, varies by region

## Deployment

```bash
# Setup
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your RDS password

# Deploy
terraform init
terraform plan
terraform apply

# Output
terraform output
```

## Monitoring

```bash
# Show running resources
terraform show

# Show current state
terraform state list

# Verify deployment
aws ec2 describe-instances \
  --filters "Name=tag:Environment,Values=baseline" \
  --query 'Reservations[].Instances[].[InstanceId,InstanceType,State.Name]'
```

## Cost Collection

Run for **~24 hours**, then:

1. AWS Console → Billing → Cost Explorer
2. Filter: `Project = cloud-cost-optimization` AND `Environment = baseline`
3. Group by: Resource
4. Take screenshot

## Cleanup

```bash
terraform destroy
```

Confirm all resources deleted:
```bash
aws ec2 describe-instances --filters "Name=tag:Environment,Values=baseline"
# Should return empty
```

## Cost-Safety Notes

- No application running (no data transfer)
- Single small RDS instance (no replication)
- No GPU, high-memory, or exotic instances
- Total estimated cost: **$3-4 USD per 24 hours**
- Free Tier may reduce actual cost

---

**Phase**: BEFORE (Phase 1)
