provider "aws" {
  # Configuration options
  #region = "us-east-2"
  region = var.cloud_region # calling variable name 
}