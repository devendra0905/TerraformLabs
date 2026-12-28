module "vpc" {
  source = "./modules/vpc"

  vpc_name            = "${var.name_prefix}-vpc"
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  azs                 = var.azs
  tags = {
    Environment = var.environment
    Project     = "TerraformLabs"
  }
}

module "security_group" {
  source = "./modules/security_group"

  sg_name     = var.sg_name
  vpc_id      = module.vpc.vpc_id
  environment = var.environment
}

module "asg" {
  source = "./modules/asg"

  name_prefix       = var.name_prefix
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  security_group_id = module.security_group.security_group_id
  subnet_ids        = module.vpc.public_subnet_ids
  min_size          = var.min_size
  max_size          = var.max_size
  desired_capacity  = var.desired_capacity
  environment       = var.environment
}

module "cloudwatch" {
  source = "./modules/cloudwatch"

  alarm_name    = "${var.name_prefix}-cpu-high"
  asg_name      = module.asg.asg_name
  cpu_threshold = var.cpu_threshold
}
