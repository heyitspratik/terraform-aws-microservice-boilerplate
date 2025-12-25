terraform {
  backend "s3" {
    # Replace these values with your S3 bucket and DynamoDB table
    bucket         = "terraform-state-bucket-prod"
    key            = "microservice/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock-prod"
    encrypt        = true
  }
}

