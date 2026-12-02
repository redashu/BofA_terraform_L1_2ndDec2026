resource "aws_instance" "example" {
  ami           = "ami-07c7e8b60dec8165c"
  instance_type = "t2.nano"
  # lets define instance name 
  tags = {
    "Name" = "ashu-linux-vm"
  }

}