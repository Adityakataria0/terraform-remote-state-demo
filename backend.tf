terraform {
  backend "s3" {
    bucket		= "tf-remote-state-demo-6-12-25"
    key			= "remote-state-demo/terraform.tfstate"
    region		= "ap-south-1"
    dynamodb_table 	= "terraform-locks-demo"
    encrypt		= true
   }
}
