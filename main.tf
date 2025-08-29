provider "aws" {
  region = var.region
}

data "aws_availability_zones" "available" {}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "subnets" {
  source          = "./modules/subnets"
  vpc_id          = module.vpc.vpc_id
  igw_id          = module.vpc.igw_id
  vpc_name        = var.vpc_name
  public_subnets  = var.public_subnet_cidrs
  private_subnets = var.private_subnet_cidrs
  azs             = data.aws_availability_zones.available.names
}

module "ec2" {
  source        = "./modules/ec2"
  ec2_name      = "nginx-server"
  subnet_id     = module.subnets.public_subnet_ids[0]
  vpc_id        = module.vpc.vpc_id
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
}

