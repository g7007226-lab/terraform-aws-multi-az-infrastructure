terraform {
  backend "s3" {
    bucket         = "terraform-state-mahadev"
    key            = "env/terraform.tfstate"
    region         = "us-east-2"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
