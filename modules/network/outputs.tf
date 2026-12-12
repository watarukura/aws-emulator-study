output "vpc_id" {
  description = "The ID of the VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "private_app_subnet_1a_id" {
  description = "The ID of the private application subnet in availability zone 1a."
  value       = aws_subnet.private_app_1a.id
}

output "private_app_subnet_1c_id" {
  description = "The ID of the private application subnet in availability zone 1c."
  value       = aws_subnet.private_app_1c.id
}
