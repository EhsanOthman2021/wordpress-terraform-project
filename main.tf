terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.28.0"
    }
    random = {
    source  = "hashicorp/random"
    version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "networking" {
  source    = "./modules/networking"
  namespace = var.namespace
}

module "rds" {
  source             = "./modules/rds"
  namespace          = var.namespace
  db_name            = var.db_name
  db_user            = var.db_user
  db_password        = var.db_password
  db_sg_id           = module.networking.db_sg_id
  private_subnet_ids = module.networking.private_subnet_ids
}

module "ec2" {
  source           = "./modules/ec2"
  namespace        = var.namespace
  instance_type    = var.instance_type
  key_name         = var.key_name
  public_subnet_id = module.networking.public_subnet_id
  web_sg_id        = module.networking.web_sg_id
}

module "ebs" {
  source            = "./modules/ebs"
  namespace         = var.namespace
  instance_id       = module.ec2.instance_id
  availability_zone = module.ec2.availability_zone
  ebs_size          = var.ebs_size
}