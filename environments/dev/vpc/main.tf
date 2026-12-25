terraform {
  required_version = ">=1.17.3"
  required_providers {
    aws = { 
      source = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "aws_modules_networking_vpc" {
  source = "git::https://github.com/thehulkhunts/aws-terraform-modules-releaser.git?ref=aws/modules/networking/vpc/v1.1.0"
   
  vpc_cidr             = var.vpc_cidr
  environment          = var.environment
  public_subnet_cidr   = var.public_subnet_cidrs
  private_subnet_cidr  = var.private_subnet_cidrs
  availability_zone    = var.availability_zones
  tags                 = var.common_tags

}

module "aws_modules_networking_security_groups" {
  source          = "git::https://github.com/thehulkhunts/aws-terraform-modules-releaser.git?ref=aws/modules/networking/security_groups/v1.3.0"

  security_groups = var.security_groups
  tags            = var.common_tags
  vpc_id          =  "module.aws_modules_networking_vpc.output.vpc_id"
  
}