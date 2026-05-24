# ─────────────────────────────────────────
# Skycast — root main.tf (fully modular)
# ─────────────────────────────────────────

# ── VPC ──────────────────────────────────
module "vpc" {
  source       = "./modules/vpc"
  cidr_block   = "10.0.0.0/16"
  project_name = var.project_name
  environment  = var.environment
}

# ── IGW ──────────────────────────────────
module "igw" {
  source           = "./modules/igw"
  vpc_id           = module.vpc.vpc_id
  application_name = var.project_name
  environment      = var.environment
}

# ── Public Route Table ────────────────────
module "public_route_table" {
  source       = "./modules/route_table_public"
  vpc_id       = module.vpc.vpc_id
  igw_id       = module.igw.igw_id
  application_name = var.project_name
}

# ── Public Subnet AZ-a ───────────────────
module "public_subnet_1" {
  source           = "./modules/subnet"
  vpc_id           = module.vpc.vpc_id
  cidr_block       = "10.0.1.0/24"
  availablity_zone = "${var.region}a"
  map_public_ip    = true
  subnet_name      = "public-1"
  project_name     = var.project_name
  environment      = var.environment
}

# ── Public Subnet AZ-b (required for ALB) ─
module "public_subnet_2" {
  source           = "./modules/subnet"
  vpc_id           = module.vpc.vpc_id
  cidr_block       = "10.0.2.0/24"
  availablity_zone = "${var.region}b"
  map_public_ip    = true
  subnet_name      = "public-2"
  project_name     = var.project_name
  environment      = var.environment
}

# ── Private Subnet AZ-a ───────────────────
module "private_subnet" {
  source           = "./modules/subnet"
  vpc_id           = module.vpc.vpc_id
  cidr_block       = "10.0.3.0/24"
  availablity_zone = "${var.region}a"
  map_public_ip    = false
  subnet_name      = "private-1"
  project_name     = var.project_name
  environment      = var.environment
}

# ── Route Table Associations ──────────────
module "rta_public_1" {
  source         = "./modules/route_table_association"
  subnet_id      = module.public_subnet_1.subnet_id
  route_table_id = module.public_route_table.route_table_id
}

module "rta_public_2" {
  source         = "./modules/route_table_association"
  subnet_id      = module.public_subnet_2.subnet_id
  route_table_id = module.public_route_table.route_table_id
}

module "rta_private" {
  source         = "./modules/route_table_association"
  subnet_id      = module.private_subnet.subnet_id
  route_table_id = module.private_route_table.route_table_id
}

# ── NAT Gateway ───────────────────────────
module "nat_gateway" {
  source           = "./modules/nat_gateway"
  public_subnet_id = module.public_subnet_1.subnet_id
  igw_id           = module.igw.igw_id
  project_name     = var.project_name
  environment      = var.environment
}

# ── Private Route Table ───────────────────
module "private_route_table" {
  source       = "./modules/route_table_private"
  vpc_id       = module.vpc.vpc_id
  natgw_id     = module.nat_gateway.nat_gateway_id
  application_name  = var.project_name
}

# ── SG: ALB ───────────────────────────────
module "sg_alb" {
  source      = "./modules/security_group"
  vpc_id      = module.vpc.vpc_id
  name        = "${var.project_name}-${var.environment}-alb-sg"
  description = "Allow HTTP from internet to ALB"
  ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "HTTP from internet"
    }
  ]
}

# ── SG: EC2 ───────────────────────────────
module "sg_ec2" {
  source      = "./modules/security_group"
  vpc_id      = module.vpc.vpc_id
  name        = "${var.project_name}-${var.environment}-ec2-sg"
  description = "Allow SSH and HTTP from ALB only"
  ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "SSH access"
    },
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/16"]
      description = "HTTP from ALB only"
    }
  ]
}

# ── EC2 (private subnet) ──────────────────
module "ec2" {
  source              = "./modules/ec2"
  ami_id              = "ami-0f58b397bc5c1f2e8"
  instance_type       = "t3.micro"
  subnet_id           = module.private_subnet.subnet_id
  security_group_ids  = [module.sg_ec2.security_group_id]
  key_name            = var.key_name
  name                = "${var.project_name}-${var.environment}-server"
  environment         = var.environment
  associate_public_ip = false
}

# ── ALB ───────────────────────────────────
module "alb" {
  source            = "./modules/alb"
  project_name      = var.project_name
  environment       = var.environment
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = [module.public_subnet_1.subnet_id, module.public_subnet_2.subnet_id]
  alb_sg_id         = module.sg_alb.security_group_id
  ec2_instance_id   = module.ec2.instance_id
  health_check_path = "/"
}