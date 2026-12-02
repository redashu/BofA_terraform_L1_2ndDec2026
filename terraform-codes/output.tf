output "ashu-output" {
  value = "Hello world from Terraform !"

}

# printing vm public ip address 
output "ashu-vm-publicIP" {
  value = aws_instance.example.public_ip
  
}