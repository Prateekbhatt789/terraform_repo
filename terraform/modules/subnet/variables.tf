variable "vpc_id" {
  description = "ID of the VPC — needed by almost every other resource"
  type = string
}

variable "cidr_block" {
  description = "Set of ip ranges assigned to vpc"
  type = string
  default = "10.0.0.0/16"
}
variable "availablity_zone" {
  description = "AZ to create the subnet"
  type = string
}
variable "map_public_ip"{
  description = "Select type of subnet public or private"
  type = bool
}
variable "environment" {
    description = "environment name: dev,staging, orprod"
    type = string
}
variable "subnet_name" {
    description = "name of subnet"
    type = string
}
variable "project_name" {
    description = "name of project"
    type = string
}