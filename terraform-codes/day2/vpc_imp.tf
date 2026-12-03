# calling existing vpc using vpc id 

data "aws_vpc" "existing" {
  id = var.vpc_info
}

# creating subnet using above vpc 
# creating subnet using above vpc 
resource "aws_subnet" "main" {
  vpc_id     = data.aws_vpc.existing.id # calling vpc exsiting
  cidr_block = var.vpc_subnet_range # will replace it
  map_public_ip_on_launch = var.vpc_public_ip

  tags = {
    Name = var.vpc_subnet_name
  }
}

# creating security group 
resource "aws_security_group" "allow_tls" {
  name        = "${var.vpc_subnet_name}-security-group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.existing.id

  tags = {
    Name = "${var.vpc_subnet_name}-security-group"
  }
}