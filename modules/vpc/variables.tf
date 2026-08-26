variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "The name of the VPC"
  type        = string
}

variable "env" {
  description = "The environment for the VPC (e.g., dev, staging, prod)"
  type        = string
}

variable "cluster_name" {
  description = "The name of the cluster associated with the VPC"
  type        = string
}
variable "public_subnet_count" {
  description = "The number of public subnets to create"
  type        = number
}
variable "public_subnet_cidr_blocks" {
  description = "A list of CIDR blocks for the public subnets"
  type        = list(string)
}
variable "public_subnet_azs" {
  description = "A list of availability zones for the public subnets"
  type        = list(string)
}

variable "private_subnet_count" {
  description = "The number of private subnets to create"
  type        = number
}
variable "private_subnet_cidr_blocks" {
  description = "A list of CIDR blocks for the private subnets"
  type        = list(string)
}
variable "private_subnet_azs" {
  description = "A list of availability zones for the private subnets"
  type        = list(string)
}