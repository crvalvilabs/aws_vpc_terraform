/*
Module: aws_vpc
Description: Main Terraform configuration for the aws_vpc module
Name: aws_deploy_vpc
*/
resource "aws_vpc" "aws_deploy_vpc" {
    for_each = var.region_vpc
    
    cidr_block           = each.value.cidr_block
    instance_tenancy     = each.value.instance_tenancy
    tags                 = each.value.tags
}