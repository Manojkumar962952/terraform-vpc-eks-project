variable "cluster_name" {
    description = "The name of the cluster associated with the VPC"
    type        = string
}

variable "env" {
    description = "The environment for the VPC (e.g., dev, staging, prod)"
    type        = string
}

variable "create_eks_cluster_role" {
    description = "Flag to determine whether to create the EKS cluster IAM role"
    type        = bool
    default     = true
}

variable "create_eks_nodegroup_role" {
    description = "Flag to determine whether to create the EKS node group IAM role"
    type        = bool
    default     = true
}

