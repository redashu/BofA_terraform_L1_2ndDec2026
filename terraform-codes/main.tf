# creating ec2 machine 

resource "aws_instance" "example" {
    ami = var.os_image
    instance_type = var.vm_size
    key_name = var.vm_key_name
    subnet_id = aws_subnet.main.id # using my subnet
    vpc_security_group_ids = [  aws_security_group.allow_tls.id ] # added my security gr
    tags = {
      "Name" = var.vm_name
    }
  
}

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
  #region = "us-east-2"
  region = var.cloud_region # calling variable name 
}
