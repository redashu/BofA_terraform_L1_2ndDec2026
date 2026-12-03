# creating ec2 machine 

resource "aws_instance" "example" {
    ami = var.os_image
    instance_type = var.vm_size
    key_name = var.vm_key_name
    subnet_id = aws_subnet.main.id # using my subnet
    tags = {
      "Name" = var.vm_name
    }
  
}