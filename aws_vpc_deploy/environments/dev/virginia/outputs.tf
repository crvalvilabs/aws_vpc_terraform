/*
Environment: Development
Description: Outputs for the AWS VPC module. It provides information about the created VPCs.
Name: vpc_info
*/
output "info" {
    description = "Information about the created VPCs"
    value       = module.vpc_aws.vpc_info
}