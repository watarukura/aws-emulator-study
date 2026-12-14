module "database" {
  source = "../../../modules/database"

  application_subnet_cidrs = [
    data.aws_subnet.private_app_1a.cidr_block,
    data.aws_subnet.private_app_1c.cidr_block,
  ]
  database_availability_zones = [
    data.aws_subnet.private_db_1a.availability_zone,
    data.aws_subnet.private_db_1c.availability_zone,
  ]
  database_subnet_ids = [
    data.aws_subnet.private_db_1a.id,
    data.aws_subnet.private_db_1c.id,
  ]
  database_instance_class     = "db.t4g.medium"
  deletion_protection         = true
  env                         = "dev"
  master_username             = "emu_admin"
  product                     = "emu"
  skip_final_snapshot         = true
  valkey_major_engine_version = "9"
  vpc_id                      = data.aws_vpc.dev.id

  rds_instances = {
    "01" = {
      promotion_tier = 1
    }
    "02" = {
      promotion_tier = 1
    }
  }
}

