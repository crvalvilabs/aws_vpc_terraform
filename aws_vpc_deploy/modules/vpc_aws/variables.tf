/*
Module: aws_vpc
Description: Variables for the aws_vpc module
*/
variable "region_vpc" {
  description        = "Enable resource creation in the specified region"
  type               = map(object({
    name             = string
    cidr_block       = string
    instance_tenancy = string
    tags             = map(string)
  }))
}
