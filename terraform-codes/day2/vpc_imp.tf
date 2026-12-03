# calling existing vpc using vpc id 

data "aws_vpc" "existing" {
  id = var.vpc_info
}