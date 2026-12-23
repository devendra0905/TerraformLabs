# terraform {
#  backend "s3" {
#    bucket         = "devendra-terraform-state-ap-southeast-2"
#    key            = "terraformlabs/terraform.tfstate"
#    region         = "ap-southeast-2"
#    dynamodb_table = "terraform-state-lock"
#    encrypt        = true
#  }
# }
# ---------
terraform {
  backend "s3" {
    bucket       = "devendra-terraform-state-ap-southeast-2"
    key          = "terraformlabs/terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
    encrypt      = true
  }
}
