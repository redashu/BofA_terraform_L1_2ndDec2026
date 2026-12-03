# calling existing vpc using vpc id 

data "aws_vpc" "existing" {
  id = var.vpc_info
}

# creating subnet using above vpc 
resource "aws_subnet" "main" {
  vpc_id     = data.aws_vpc.existing.id # calling vpc exsiting
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "ashu-subnet"
  }
}