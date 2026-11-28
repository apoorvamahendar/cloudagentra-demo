resource "aws_vpc" "test_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name  = "test"
    Stack = "network"
  }
}

output "test_vpc_id" {
  description = "ID of the VPC named 'test'"
  value       = aws_vpc.test_vpc.id
}

output "test_vpc_arn" {
  description = "ARN of the VPC named 'test'"
  value       = aws_vpc.test_vpc.arn
}