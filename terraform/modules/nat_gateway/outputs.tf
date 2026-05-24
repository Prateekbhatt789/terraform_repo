# modules/nat_gateway/outputs.tf

output "nat_gateway_id" {
  description = "NAT gateway ID — used by private route table"
  value       = aws_nat_gateway.main.id
}

output "eip_public_ip" {
  description = "Elastic IP attached to the NAT gateway"
  value       = aws_eip.nat.public_ip
}