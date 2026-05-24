variable "cidr_vpc" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "cidr_subnet_one" {
  description = "CIDR block for the first tier subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "cidr_subnet_two" {
  description = "CIDR block for the second tier subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "cidr_block_route_table" {
  description = "CIDR block for the route table"
  type        = string
  default     = "0.0.0.0/0"
}

variable "ingress_cidr_blocks" {
  description = "List of CIDR blocks to allow ingress"
  type        = list(string)
  default     = ["193.186.4.236/32"]
}

variable "ingress_ssh_port" {
  description = "Port for SSH ingress"
  type        = number
  default     = 22
}