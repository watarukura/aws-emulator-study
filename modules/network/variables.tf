variable "account_id" {
  description = "AWS Account ID"
  type        = string
}

variable "env" {
  description = "env(prd|stg|dev)"
  type        = string
}

variable "private_app_subnet_1a_cidr" {
  description = "Subnet CIDR for app 1a"
  type        = string
}

variable "private_app_subnet_1c_cidr" {
  description = "Subnet CIDR for app 1c"
  type        = string
}

variable "private_db_subnet_1a_cidr" {
  description = "Subnet CIDR for db 1a"
  type        = string
}

variable "private_db_subnet_1c_cidr" {
  description = "Subnet CIDR for db 1c"
  type        = string
}

variable "product" {
  description = "Product name"
  type        = string
}

variable "public_subnet_1a_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "public_subnet_1c_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}
