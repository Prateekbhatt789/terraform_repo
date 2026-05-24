resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = var.public_subnet_id    # NAT must live in public subnet

  tags = {
    Name = "${var.project_name}-${var.environment}-nat-gw"
  }

  depends_on = [var.igw_id]              # ensures IGW exists before NAT
}