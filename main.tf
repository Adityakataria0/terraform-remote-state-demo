provider "aws" {
	region = "ap-south-1"
}


# Create S3 bucket for remote state
resource "aws_s3_bucket" "tf_state" {
  bucket = "tf-remote-state-demo-6-12-25"
  
  tags = {
    Name = "terraform-remote-state-bucket"
  }
}

# Enable versioning for safety
resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Create DynamoDB table for state lock
resource "aws_dynamodb_table" "tf_lock" {
  name		= "terraform-locks-demo"
  billing_mode  = "PAY_PER_REQUEST"
  hash_key	= "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
