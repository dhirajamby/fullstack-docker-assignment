terraform {
  backend "s3" {
    bucket         = "fullstack-terraform-state-265315779833-ap-southeast-2"
    key            = "part1/terraform.tfstate"
    region         = "ap-southeast-2"
    encrypt        = true
    dynamodb_table = "fullstack-terraform-locks"
  }
}
