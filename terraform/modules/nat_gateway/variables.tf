# modules/nat_gateway/variables.tf

variable "public_subnet_id" {
  description = "Public subnet where NAT gateway will be placed"
  type        = string
}

variable "igw_id" {
  description = "Internet gateway ID — ensures IGW exists before NAT is created"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name: dev, staging, or prod"
  type        = string
}