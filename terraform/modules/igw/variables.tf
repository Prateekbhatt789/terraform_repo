variable "vpc_id" {
  description = "VPC id to which igw should connect"
  type = string
}
variable "application_name" {
  description = "Name of application"
  type = string
}
variable "environment" {
  description = "name of environment: dev,staging, or prod"
  type = string
}