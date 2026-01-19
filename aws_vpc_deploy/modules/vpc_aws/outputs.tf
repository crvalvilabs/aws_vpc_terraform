/*
Module: aws_vpc
Description: Outputs for the AWS VPC module. It provides information about the created VPCs.
Name: vpc_info
*/
output "vpc_info" {
  description = "Information about the created VPCs"
  value = {
    for region, vpc in aws_vpc.aws_deploy_vpc :
    region => {
      vpc_id     = vpc.id
      region     = vpc.region
      cidr_block = vpc.cidr_block
      tags       = vpc.tags
    }
  }
}