module "vpc" {
  source = "./modules/vpc"

  vpc_name = "${var.project_name}-vpc"
  vpc_cidr = var.vpc_cidr

  tags = local.common_tags
}


module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_id               = module.vpc.vpc_id
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs

  igw_id            = module.vpc.igw_id

  tags = local.common_tags
}

module "security" {
  source = "./modules/security"

  project_name     = var.project_name
  vpc_id           = module.vpc.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr

  tags = local.common_tags
}

module "ec2" {
  source = "./modules/ec2"

  project_name      = var.project_name
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.security.ec2_security_group_id
  ami               = var.ami
  instance_type     = var.instance_type
  key_name          = var.key_name

  tags = local.common_tags
}

