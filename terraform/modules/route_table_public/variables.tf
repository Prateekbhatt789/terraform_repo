variable "vpc_id" {
  description = "VPC id to which igw should connect"
  type = string
}
variable "igw_id" {
  description = "Internet gateway id"
  type = string
}
variable "application_name" {
  description = "Name of application"
  type = string
}