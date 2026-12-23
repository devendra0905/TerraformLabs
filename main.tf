module "security_group" {
  source = "./modules/security_group"

  sg_name     = var.sg_name
  vpc_id      = var.vpc_id
  environment = var.environment
}

module "asg" {
  source = "./modules/asg"

  name_prefix       = var.name_prefix
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  security_group_id = module.security_group.security_group_id
  subnet_ids        = var.subnet_ids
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
