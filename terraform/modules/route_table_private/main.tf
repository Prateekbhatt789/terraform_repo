resource "aws_route_table" "private" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = var.natgw_id
  }
  tags = {
    Name = "${var.application_name}-private-ig"
  }
}