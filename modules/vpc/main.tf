locals {
  cluster-name = var.cluster_name
}


resource "aws_vpc" "vpc" {
  cidr_block           = var.cidr_block
  instance_tenancy = "default"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = var.vpc_name
    Environment = var.env
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name        = "${var.vpc_name}-igw"
    Environment = var.env
    "kubernetes.io/cluster/${local.cluster-name}" = "owned"
  }
  depends_on = [aws_vpc.vpc]
}

resource "aws_subnet" "public_subnet" {
    count =var.public_subnet_count
    vpc_id            = aws_vpc.vpc.id
    cidr_block        = var.public_subnet_cidr_blocks[count.index]
    availability_zone = var.public_subnet_azs[count.index]
    map_public_ip_on_launch = true

    tags = {
        Name        = "${var.vpc_name}-public-subnet-${count.index + 1}"
        Environment = var.env
        "kubernetes.io/cluster/${local.cluster-name}" = "owned"
        "kubernetes.io/role/elb" = "1"
    } 

    depends_on = [aws_vpc.vpc]
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
    Name        = "${var.vpc_name}-public-route-table"
    Environment = var.env
    "kubernetes.io/cluster/${local.cluster-name}" = "owned"
  }
  depends_on = [aws_vpc.vpc]
}

resource "aws_route_table_association" "public_route_table_association" {
  count          = var.public_subnet_count
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_route_table.id

 depends_on = [aws_vpc.vpc, aws_subnet.public_subnet, aws_route_table.public_route_table]
}

resource "aws_subnet" "private_subnet" {
    count = var.private_subnet_count
    vpc_id            = aws_vpc.vpc.id
    cidr_block        = var.private_subnet_cidr_blocks[count.index]
    availability_zone = var.private_subnet_azs[count.index]

  tags = {
    Name        = "${var.vpc_name}-private-subnet-${count.index + 1}"
    Environment = var.env
    "kubernetes.io/cluster/${local.cluster-name}" = "owned"
    "kubernetes.io/role/internal-elb" = "1"
  }

  depends_on = [aws_vpc.vpc]
  
}

resource "aws_eip" "nat_eip" {
    domain = "vpc"
    tags = {
        Name        = "${var.vpc_name}-nat-eip"
        Environment = var.env
        "kubernetes.io/cluster/${local.cluster-name}" = "owned"
    }
    
    depends_on = [aws_vpc.vpc]
  
}

resource "aws_nat_gateway" "nat_gw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet[0].id

  tags = {
    Name        = "${var.vpc_name}-nat-gateway"
    Environment = var.env
    "kubernetes.io/cluster/${local.cluster-name}" = "owned"
  }

  depends_on = [aws_vpc.vpc, aws_subnet.public_subnet, aws_eip.nat_eip]
  
}

resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw.id
  }
  tags = {
    Name        = "${var.vpc_name}-private-route-table"
    Environment = var.env
    "kubernetes.io/cluster/${local.cluster-name}" = "owned"
  }
  depends_on = [aws_vpc.vpc]
}

resource "aws_route_table_association" "private_route_table_association" {
    
  count          = var.private_subnet_count
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private_route_table.id

  depends_on = [aws_vpc.vpc, aws_subnet.private_subnet, aws_route_table.private_route_table]
}

resource "aws_security_group" "eks-cluster-sg" {
  name        = "${var.vpc_name}-eks-cluster-sg"
  description = "Security group for jump host aor bastion host"
  vpc_id      = aws_vpc.vpc.id

   ingress{
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
   }
    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
}
