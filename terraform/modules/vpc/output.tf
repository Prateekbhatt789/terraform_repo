output "vpc_id" {
  description = "ID of the VPC — needed by almost every other resource"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC — useful for security group rules"
  value       = aws_vpc.main.cidr_block
}
