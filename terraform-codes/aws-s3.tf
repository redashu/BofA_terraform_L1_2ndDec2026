terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-2"
}


resource "aws_s3_bucket" "name" {
    bucket = "ashutoshh-bofa-terraform-bucket"
  
}