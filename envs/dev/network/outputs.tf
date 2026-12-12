output "vpc_id" {
  description = "The ID of the VPC."
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC."
  value       = module.network.vpc_cidr
}

output "private_app_subnet_ids" {
  description = "The IDs of the private application subnets."
  value = [
    module.network.private_app_subnet_1a_id,
    module.network.private_app_subnet_1c_id,
  ]
}
