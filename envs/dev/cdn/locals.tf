locals {
  application_domain_name = "emu.example.com"
  alb_domain_name         = "alb.${local.application_domain_name}"
}