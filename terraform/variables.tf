variable "region" {
    description = "cloud provider region"
    type = string
    default = "ap-south-1"
}
variable "profile"{
    description = "Aws CLI named profile from secrets"
    type = string
    default = "default"
}
variable "environment" {
    description = "environment name: dev,staging, orprod"
    type = string
}
variable "project_name" {
    description = "name of project"
    type = string
}
variable "owner" {
    description = "Team or Owner responsible for managing- used in defailt tags"
    type = string
}

variable "key_name" {
  description = "Name of the AWS key pair to use for SSH access to EC2"
  type        = string
}