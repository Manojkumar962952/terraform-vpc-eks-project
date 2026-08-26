provider "aws" {
  region = "ap-south-1"
  default_tags {
    tags = {
      Project     = "terraform-production-aws"
      ManagedBy   = "Terraform"
      Environment = "dev"
      Owner       = "DevOps"
    }
  }
}