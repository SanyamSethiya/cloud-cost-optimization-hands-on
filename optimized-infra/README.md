# Optimized Infrastructure

Cost-optimized version with realistic right-sizing and efficiency improvements.

## Optimizations Applied

| Component | Baseline | Optimized | Savings |
|-----------|----------|-----------|---------|
| EC2 Instance | t3.medium | t3.micro | ~50% |
| EBS Volume | 100GB gp2 | 20GB gp3 | ~80% |
| RDS Retention | 30 days | 7 days | ~75% |
| CloudWatch Logs | 30 days | 7 days | ~75% |
| NAT Gateway | 1x ($32/mo) | Removed | $32/mo |
| S3 Storage | Standard | Intelligent-Tiering | Variable |

## Cost Drivers (Optimized)

| Resource | Config | Monthly Cost* |
|----------|--------|---|
| EC2 t3.micro | 730 hrs | ~$8 |
| EBS 20GB gp3 | gp3 | ~$1 |
| RDS Backup | 7 days | ~$1 |
| CloudWatch | 7-day retention | ~$0.50 |
| **Total** | | **~$10-15** |

*Estimated us-east-1, varies by region

**Estimated 24-hour cost: $0.50-1.00 USD** (vs ~$3-4 for baseline)

## Key Changes

### Compute
- **t3.medium → t3.micro**: Demo doesn't need medium instance
- **Cost Impact**: 50% reduction

### Storage
- **100GB → 20GB**: Right-sized for demo
- **gp2 → gp3**: Slightly cheaper performance
- **Cost Impact**: 80% reduction

### Database
- **30-day → 7-day retention**: Demo doesn't need month-long backups
- **Cost Impact**: ~$3/month savings

### Networking
- **NAT Gateway removed**: Demo infrastructure doesn't need outbound NAT
- **Cost Impact**: $32/month savings

### Monitoring
- **30-day → 7-day logs**: Demo doesn't need extensive logging history
- **Cost Impact**: ~$1.50/month savings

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

## Cost Collection

Run for **~24 hours**, then:

1. AWS Console → Billing → Cost Explorer
2. Filter: `Project = cloud-cost-optimization` AND `Environment = optimized`
3. Group by: Resource
4. Take screenshot
5. Compare with baseline screenshot

## Comparison

Expected results:
- **Baseline**: $3-4 per 24 hours
- **Optimized**: $0.50-1.00 per 24 hours
- **Savings**: ~70-80% cost reduction

Actual savings will vary based on:
- AWS region
- Free Tier eligibility
- Exact runtime duration
- AWS pricing changes

## Cleanup

```bash
terraform destroy
```

Verify all deleted:
```bash
aws ec2 describe-instances --filters "Name=tag:Environment,Values=optimized"
# Should return empty
```

---

**Phase**: AFTER (Phase 2)
