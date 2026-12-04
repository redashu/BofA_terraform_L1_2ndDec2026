resource "null_resource" "demo" {

  triggers = {
    demo_version = "1"
  }

  provisioner "local-exec" {
    command = "echo Terraform null_resource demo completed"
  }
}

resource "tls_private_key" "my_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# region name 
variable "cloud_region" {
    description = "name of aws region" # optional
    default = "us-east-2" # default value optional 
    type = string # optinal 
  
}
variable "os_image" {}
variable "vm_size" {}
variable "vm_name" {}
variable "vm_key_name" {}
variable "vpc_info" {}
variable "vpc_subnet_range" {}
variable "vpc_subnet_name" {}
variable "vpc_public_ip" {
    type = bool
   
}

resource "aws_key_pair" "generated_key" {
  key_name   = var.vm_key_name
  public_key = tls_private_key.my_key.public_key_openssh
}

resource "local_file" "private_key" {
  content         = tls_private_key.my_key.private_key_pem
  filename        = pathexpand("~/.ssh/${var.vm_key_name}.pem")
  file_permission = "0600"
}


resource "aws_instance" "example" {
  ami                    = var.os_image
  instance_type          = var.vm_size
  key_name               = aws_key_pair.generated_key.key_name

#   subnet_id              = aws_subnet.main.id
#   vpc_security_group_ids = [
#     aws_security_group.allow_tls.id
#   ]

  tags = {
    Name = var.vm_name
  }

  depends_on = [
    local_file.private_key
  ]
   # SSH connection configuration
  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("~/.ssh/${var.vm_key_name}.pem")
    host        = self.public_ip
    timeout     = "5m"
  }

  # Execute commands on EC2
  provisioner "remote-exec" {
    inline = [
      "sudo dnf install -y httpd",
      "sudo systemctl enable httpd",
      "sudo systemctl start httpd"
     
    ]
  }

}