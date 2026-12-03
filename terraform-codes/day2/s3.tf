# data means we are calling existing resources

data "aws_s3_bucket" "existing" {
  bucket = "ashutoshh-tf-test-bucket"
  region = "ap-south-1"
}