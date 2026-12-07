terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "fullstack-terraform-state-265315779833-ap-southeast-2"
    key            = "part3/terraform.tfstate"
    region         = "ap-southeast-2"
    encrypt        = true
    dynamodb_table = "fullstack-terraform-locks"
  }
}

provider "aws" {
  region = "ap-southeast-2"
}
