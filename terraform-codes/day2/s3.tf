# data means we are calling existing resources

data "aws_s3_bucket" "existing" {
  bucket = "ashutoshh-tf-test-bucket"
  region = "ap-south-1"
}

# creating folder in my bucket

resource "aws_s3_object" "create_folder" {
  bucket = data.aws_s3_bucket.existing.id
  key    = "ashu-data/" # name of folder
  content = "" # empty object
  region = data.aws_s3_bucket.existing.region

  
}


# uploading some data to folder 

resource "aws_s3_object" "uploading_data" {
  bucket = data.aws_s3_bucket.existing.id
  key    = "ashu-data/ashu.txt" # name of folder
  source = "ashu.txt"
  etag = filemd5("ashu.txt")
  content_type = "text/plain"
  region = data.aws_s3_bucket.existing.region

  
}