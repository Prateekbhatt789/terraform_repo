variable "cidr_block" {
  description = "Set of ip ranges assigned to vpc"
  type = string
  default = "10.0.0.0/16"
}
variable "environment" {
    description = "environment name: dev,staging, orprod"
    type = string
}
variable "project_name" {
    description = "name of project"
    type = string
}
