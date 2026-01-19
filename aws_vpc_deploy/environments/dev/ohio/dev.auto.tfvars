/*
Environment: Development
Description: Variable values for the development environment VPC configuration
*/
region_vpc = {
  vpc_ohio = {
    region           = "us-east-2"
    name             = "ohio-vpc"
    cidr_block       = "10.0.0.0/16"
    instance_tenancy = "default"
    tags = {
      Name        = "ohio-vpc-dev"
      Environment = "Development"
    }
  }
}