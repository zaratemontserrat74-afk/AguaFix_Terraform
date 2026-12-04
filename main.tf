terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "storage" {
  source = "./modules/storage"

  images_bucket_name = var.images_bucket_name
  front_bucket_name  = var.front_bucket_name
}

module "server" {
  source = "./modules/server"

  project_name        = var.project_name
  instance_type       = var.instance_type
  ssh_public_key_path = var.ssh_public_key_path
  ssh_allowed_cidr    = var.ssh_allowed_cidr

  docker_user = var.docker_user

  db_username = var.db_username
  db_password = var.db_password
  db_database = var.db_database

  mail_host         = var.mail_host
  mail_port         = var.mail_port
  mail_user         = var.mail_user
  mail_password     = var.mail_password
  maintenance_email = var.maintenance_email

  aws_region            = var.aws_region
  aws_access_key_id     = var.app_aws_access_key_id
  aws_secret_access_key = var.app_aws_secret_access_key
  images_bucket_name    = module.storage.images_bucket_name

  noip_username = var.noip_username
  noip_password = var.noip_password
  noip_hostname = var.noip_hostname
}