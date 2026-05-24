resource "aws_subnet" "main" {
  vpc_id               = var.vpc_id
  cidr_block           = var.cidr_block
  availability_zone =   var.availablity_zone
  map_public_ip_on_launch  = var.map_public_ip

  tags = {
    Name = "${var.project_name}-${var.environment}-${var.subnet_name}-subnet"
  }
}
