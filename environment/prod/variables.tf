variable "env" {
  description = "The environment for the infrastructure"
}
variable "vpc_name" {
  description = "The name of the VPC"
}
variable "cidr_block" {
  description = "The CIDR block for the VPC"
}
variable "cluster_name" {
  description = "The name of the cluster associated with the VPC"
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

variable "spot_instance_type" {
  description = "The instance type for the spot node group"
  type        = string
}
variable "on_demand_instance_type" {
  description = "The instance type for the on-demand node group"
  type        = string
}
variable "eks_desired_capacity" {
  description = "The desired capacity for the EKS cluster"
  type        = number
}
variable "spot_desired_capacity" {
  description = "The desired capacity for the spot node group"
  type        = number
}
variable "spot_max_size" {
  description = "The maximum size for the spot node group"
  type        = number
}
variable "spot_min_size" {
  description = "The minimum size for the spot node group"
  type        = number
}
variable "on_demand_desired_capacity" {
  description = "The desired capacity for the on-demand node group"
  type        = number
}
variable "on_demand_max_size" {
  description = "The maximum size for the on-demand node group"
  type        = number
}
variable "on_demand_min_size" {
  description = "The minimum size for the on-demand node group"
  type        = number
}
variable "environment" {
  description = "The environment for the infrastructure"
  type        = string
}
variable "cluster_version" {
  description = "The version of the EKS cluster"
  type        = string
}
variable "create_eks_cluster" {
  description = "Whether to create the EKS cluster"
  type        = bool
}
variable "create_eks_nodegroup" {
  description = "Whether to create the EKS node group"
  type        = bool
}
variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}
variable "spot_disk_size" {
  description = "The size of the disk for the spot node group"
}

