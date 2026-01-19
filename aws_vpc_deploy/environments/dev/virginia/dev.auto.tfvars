/*
Environment: Development
Description: Variable values for the development environment VPC configuration
*/
region_vpc = {
        vpc_virginia = {
        region          =  "us-east-1"
        name           =  "virginia-vpc"
        cidr_block      =  "10.1.0.0/16"
        instance_tenancy =  "default"
        tags = {
            Name        = "virginia-vpc-dev"
            Environment = "development"
        }
    }
}