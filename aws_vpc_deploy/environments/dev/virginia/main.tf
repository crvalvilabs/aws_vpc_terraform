/*
Envcironment: Development
Description: Main Terraform configuration file for deploying AWS VPC in the development environment.
*/
module "vpc_aws" {
  source = "../../../modules/vpc_aws"
  
  region_vpc = var.region_vpc
}