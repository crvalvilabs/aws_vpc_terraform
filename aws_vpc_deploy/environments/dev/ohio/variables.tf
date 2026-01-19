/*
Environment: Development
Description: Variables for the development environment VPC configuration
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
