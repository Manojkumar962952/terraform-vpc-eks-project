terraform {
  backend "s3" {
    bucket       = "terraform-remote-backend-9629"
    key          = "path/to/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
    encrypt      = true
  }
}   