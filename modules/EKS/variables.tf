variable "cluster_name" {
  description = "The name of the EKS cluster"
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

variable "environment" {
  description = "The environment for the EKS cluster"
  type        = string
}

variable "on_demand_instance_type" {
  description = "The instance type for the on-demand node group"
  type        = string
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

variable "spot_instance_type" {
  description = "The instance type for the spot node group"
  type        = string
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

variable "create_eks_nodegroup" {
  description = "Whether to create the EKS node group"
  type        = bool    
}
variable "create_eks_nodegroup_role" {
  description = "Whether to create the EKS node group IAM role"
  type        = bool    
}

variable "create_eks_cluster_role" {
  description = "Whether to create the EKS cluster IAM role"
  type        = bool    
}

variable "create_eks_oidc_provider" {
  description = "Whether to create the EKS OIDC provider"
  type        = bool    
}

variable "create_eks_oidc_provider_role" {
  description = "Whether to create the EKS OIDC provider IAM role"
  type        = bool    
}
variable "create_eks_oidc_provider_policy" {
  description = "Whether to create the EKS OIDC provider IAM policy"
  type        = bool    
}


variable "spot_disk_size" {
  description = "The disk size for the spot node group"
  type        = number
}

variable "eks_cluster_role_arn" {
  description = "IAM role ARN for the EKS cluster"
  type        = string
}

variable "eks_nodegroup_role_arn" {
  description = "IAM role ARN for the EKS node group"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for EKS"
  type        = list(string)
}
variable "eks_cluster_security_group_id" {
  description = "EKS cluster security group ID"
  type        = string
}
