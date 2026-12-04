provider "aws" {
  region = "us-east-2"
}

terraform {
  required_version = ">= 1.11"

  backend "s3" {
    bucket       = "ashutoshh-tf-test-bucket"
    key          = "demo/ashutoshh/terraform.tfstate"
    encrypt      = true
    region       = "ap-south-1"
    use_lockfile = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}