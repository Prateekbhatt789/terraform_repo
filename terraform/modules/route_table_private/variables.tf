variable "vpc_id" {
  description = "VPC id to which igw should connect"
  type = string
}
variable "natgw_id" {
  description = "Nat gateway id"
  type = string
}
variable "application_name" {
  description = "Name of application"
  type = string
}