/*
Environment: Development
Backend: S3
Description: This configuration sets up a local backend for Terraform state management in a development environment.
*/
terraform {
    backend "s3" {
        bucket         = "valvilabs-data-dev"
        key            = "dev/virginia/terraform.tfstate"
        region         = "us-east-1"
        encrypt        = true
    }
}