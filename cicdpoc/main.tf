resource "null_resource" "demo" {

  triggers = {
    demo_version = "1"
  }

  provisioner "local-exec" {
    command = "echo Terraform null_resource demo completed"
  }
}