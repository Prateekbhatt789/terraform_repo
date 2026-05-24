variable "subnet_id" {
  description = "Subnet to associate with the route table"
  type        = string
}

variable "route_table_id" {
  description = "Route table to associate with the subnet"
  type        = string
}