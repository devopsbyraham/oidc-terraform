terraform {
  backend "s3" {
    bucket       = "terraform-oidc-github-backend"
    key          = "terraform.tfstate"
    region       = "ap-south-1" 
    encrypt      = true
    use_lockfile = true
  }
}
