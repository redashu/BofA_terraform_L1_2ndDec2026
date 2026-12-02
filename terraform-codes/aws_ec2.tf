resource "aws_instance" "example" {
  ami           = "ami-07c7e8b60dec8165c"
  instance_type = "t2.nano"
  # private key name to attach in instance
  key_name = "ashu-datadog"
  # security group id define firewall for machine 
  vpc_security_group_ids = [ "sg-0d51375dd90f0dd8e" ]
  # lets define instance name 
  tags = {
    "Name" = "ashu-linux-vm"
  }

}