locals {
  environment = var.env
}

module "vpc" {
  source                     = "../../modules/vpc"
  vpc_name                   = var.vpc_name
  cidr_block                 = var.cidr_block
  public_subnet_count        = var.public_subnet_count
  private_subnet_count       = var.private_subnet_count
  cluster_name               = var.cluster_name
  env                        = local.environment
  public_subnet_azs          = var.public_subnet_azs
  private_subnet_azs         = var.private_subnet_azs
  public_subnet_cidr_blocks  = var.public_subnet_cidr_blocks
  private_subnet_cidr_blocks = var.private_subnet_cidr_blocks
}

module "IAM" {
  source                    = "../../modules/IAM"
  env                       = local.environment
  cluster_name              = var.cluster_name
  create_eks_cluster_role   = true
  create_eks_nodegroup_role = true
}

module "eks" {
  source                          = "../../modules/eks"
  cluster_name                    = var.cluster_name
  create_eks_cluster              = true
  create_eks_nodegroup            = true
  spot_instance_type              = var.spot_instance_type
  on_demand_instance_type         = var.on_demand_instance_type
  spot_desired_capacity           = var.spot_desired_capacity
  spot_max_size                   = var.spot_max_size
  spot_min_size                   = var.spot_min_size
  on_demand_desired_capacity      = var.on_demand_desired_capacity
  on_demand_max_size              = var.on_demand_max_size
  on_demand_min_size              = var.on_demand_min_size
  environment                     = local.environment
  spot_disk_size                  = var.spot_disk_size
  create_eks_oidc_provider        = true
  create_eks_cluster_role         = true
  create_eks_oidc_provider_policy = true
  create_eks_nodegroup_role       = true
  create_eks_oidc_provider_role   = true
  cluster_version                 = var.cluster_version
  eks_cluster_role_arn            = module.IAM.eks_cluster_role_arn
  eks_nodegroup_role_arn          = module.IAM.eks_nodegroup_role_arn

  private_subnet_ids            = module.vpc.private_subnet_ids
  eks_cluster_security_group_id = module.vpc.eks_cluster_security_group_id

}

