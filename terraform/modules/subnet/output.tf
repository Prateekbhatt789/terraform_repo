output "subnet_id" {
  description = "ID of the VPC — needed by almost every other resource"
  value       = aws_subnet.main.id
}
