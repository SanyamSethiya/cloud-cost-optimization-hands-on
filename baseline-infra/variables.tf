variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "baseline"
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "cloud-cost-optimization"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "ec2_instance_type" {
  description = "EC2 instance type - DELIBERATELY OVERSIZED FOR BASELINE"
  type        = string
  default     = "t3.medium"
}

variable "ebs_volume_size" {
  description = "EBS volume size in GB - DELIBERATELY OVERSIZED FOR BASELINE"
  type        = number
  default     = 100
}

variable "cloudwatch_log_retention_days" {
  description = "CloudWatch log retention - DELIBERATELY HIGH FOR BASELINE"
  type        = number
  default     = 30
}

variable "rds_instance_class" {
  description = "RDS instance type"
  type        = string
  default     = "db.t3.micro"
}

variable "rds_allocated_storage" {
  description = "RDS allocated storage in GB"
  type        = number
  default     = 20
}

variable "rds_backup_retention_days" {
  description = "RDS backup retention - DELIBERATELY HIGH FOR BASELINE"
  type        = number
  default     = 30
}

variable "rds_password" {
  description = "RDS database password"
  type        = string
  sensitive   = true
}

variable "enable_nat_gateway" {
  description = "Enable NAT Gateway - UNNECESSARY FOR BASELINE BUT INCLUDED FOR COST"
  type        = bool
  default     = true
}

locals {
  common_tags = {
    Project      = var.project_name
    Environment  = var.environment
    ManagedBy    = "terraform"
    CostPhase    = "baseline"
    CreatedDate  = timestamp()
  }
}
