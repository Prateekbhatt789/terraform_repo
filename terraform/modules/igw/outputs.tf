output "igw_id" {
  value = aws_internet_gateway.main.id
}
output "vpc_id" {
  value = aws_internet_gateway.main.vpc_id
}
output "igw_arn"{
    value = aws_internet_gateway.main.arn
}