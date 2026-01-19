/*
Environment: Development
Description: Configuration file specifying the required Terraform version and AWS provider for the development environment.
*/
terraform {
    required_version = "~> 1.14.3"
    
    required_providers {
        aws = {
        source  = "hashicorp/aws"
        version = "~> 6.0"
        }
    }
}