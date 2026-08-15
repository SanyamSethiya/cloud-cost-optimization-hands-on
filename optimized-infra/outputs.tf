output "vpc_id" {
  value = aws_vpc.main.id
}

output "ec2_instance_id" {
  value = aws_instance.app.id
}

output "ec2_instance_type" {
  value = aws_instance.app.instance_type
}

output "ebs_volume_size" {
  value = aws_instance.app.root_block_device[0].volume_size
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "rds_instance_class" {
  value = aws_db_instance.mysql.instance_class
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "s3_bucket_name" {
  value = aws_s3_bucket.data.id
}

output "cloudwatch_log_group" {
  value = aws_cloudwatch_log_group.app.name
}

output "cost_savings" {
  value = "NAT Gateway eliminated, smaller EC2 & EBS, shorter retention periods"
}
