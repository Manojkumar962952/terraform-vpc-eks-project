resource "aws_eks_cluster" "eks" {
  count = var.create_eks_cluster ? 1 : 0
  name     = var.cluster_name
  role_arn = var.eks_cluster_role_arn
  version  = var.cluster_version

  vpc_config {
    subnet_ids = var.private_subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = true
    security_group_ids = [var.eks_cluster_security_group_id]
  }

  access_config {
    authentication_mode = "CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }
    tags = {
    Name        = var.cluster_name  
    environment = var.environment
  }
  
}

resource "aws_iam_openid_connect_provider" "eks-oidc" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks-certificate.certificates[0].sha1_fingerprint]
  url             = data.tls_certificate.eks-certificate.url
}

resource "aws_eks_addon" "vpc-cni" {
  cluster_name = aws_eks_cluster.eks[0].name
  addon_name   = "vpc-cni"
}
resource "aws_eks_addon" "coredns" {
  cluster_name = aws_eks_cluster.eks[0].name
  addon_name   = "coredns"
}
resource "aws_eks_addon" "kube-proxy" {
  cluster_name = aws_eks_cluster.eks[0].name
  addon_name   = "kube-proxy"
}
resource "aws_eks_addon" "aws-ebs-csi-driver" {
  cluster_name = aws_eks_cluster.eks[0].name
  addon_name   = "aws-ebs-csi-driver" 
}

resource "aws_eks_node_group" "on_demand" {
  cluster_name = aws_eks_cluster.eks[0].name
  node_group_name = "${var.cluster_name}-on-demand"
  node_role_arn = var.eks_nodegroup_role_arn
  subnet_ids = var.private_subnet_ids

  scaling_config {
    desired_size = var.on_demand_desired_capacity
    max_size     = var.on_demand_max_size
    min_size     = var.on_demand_min_size
  }

  instance_types = [var.on_demand_instance_type]
  capacity_type = "ON_DEMAND"
  labels = {
    type = "on-demand"
  }

  update_config {
    max_unavailable = 1
  }
    
    tags = {
    Name        = "${var.cluster_name}-on-demand"}
    tags_all ={
        "kubernetes.io/cluster/${var.cluster_name}" = "owned"
        "Name" = "${var.cluster_name}-on-demand"
    }
}

resource "aws_eks_node_group" "spot-node" {
  cluster_name    = aws_eks_cluster.eks[0].name
  node_group_name = "${var.cluster_name}-spot"
    node_role_arn   = var.eks_nodegroup_role_arn
    subnet_ids      = var.private_subnet_ids
    scaling_config {
     desired_size = var.spot_desired_capacity
     max_size     = var.spot_max_size
     min_size     = var.spot_min_size
    }
    instance_types = [var.spot_instance_type]
    capacity_type  = "SPOT"
    update_config {
        max_unavailable = 1
    }

    tags = {
        Name        = "${var.cluster_name}-spot"
    }
    tags_all = {
        "kubernetes.io/cluster/${var.cluster_name}" = "owned"
        "Name" = "${var.cluster_name}-spot"
    }

    labels = {
        type = "spot"
        lifecycle = "spot"
    }
    disk_size = var.spot_disk_size
    depends_on = [ aws_eks_cluster.eks[0] ]
}