variable "application_subnet_cidrs" {
  description = "CIDR blocks of application subnets allowed to connect to the database and cache."
  type        = list(string)
}

variable "database_availability_zones" {
  description = "Availability zones for the Aurora PostgreSQL instances."
  type        = list(string)
}

variable "database_instance_class" {
  description = "Instance class for Aurora PostgreSQL."
  type        = string
}

variable "database_subnet_ids" {
  description = "Private subnet IDs for the database and cache."
  type        = list(string)
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled for the Aurora cluster."
  type        = bool
}

variable "env" {
  description = "Environment name."
  type        = string
}

variable "master_username" {
  description = "Master username for the Aurora PostgreSQL cluster."
  type        = string
}

variable "product" {
  description = "Product name."
  type        = string
}

variable "skip_final_snapshot" {
  description = "Whether to skip the final snapshot when deleting the Aurora cluster."
  type        = bool
}

variable "valkey_major_engine_version" {
  description = "Major engine version for the Valkey Serverless cache."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the database and cache are deployed."
  type        = string
}

variable "rds_instances" {
  description = "RDS Instances"
  type = map(
    object({
      promotion_tier = number
    })
  )
}