terraform {
  backend "s3" {
    # Replace these values with your S3 bucket and DynamoDB table
    bucket         = "terraform-state-bucket-staging"
    key            = "microservice/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock-staging"
    encrypt        = true
  }
}

