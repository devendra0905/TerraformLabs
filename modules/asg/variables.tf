variable "name_prefix" {
  description = "Prefix for Launch Template and Auto Scaling Group"
  type        = string
}

variable "ami_id" {
  description = "Golden AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "EC2 Key Pair name for SSH access"
  type        = string
}

variable "security_group_id" {
  description = "Security Group ID to attach"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the Auto Scaling Group"
  type        = list(string)
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 3
}

variable "desired_capacity" {
  type    = number
  default = 1
}

variable "environment" {
  type    = string
  default = "lab"
}
