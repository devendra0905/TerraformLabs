variable "aws_region" {
  description = "AWS region for provisioning resources"
  type        = string
  default     = "ap-southeast-2"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "azs" {
  description = "Availability zones for public subnets"
  type        = list(string)
  default     = ["ap-southeast-2a", "ap-southeast-2b"]
}

variable "sg_name" {
  description = "Name of the Security Group"
  type        = string
  default     = "k8s-worker-sg"
}

variable "environment" {
  description = "Environment tag (e.g., dev, lab, prod)"
  type        = string
  default     = "lab"
}

variable "name_prefix" {
  description = "Prefix for Launch Template, Auto Scaling Group, and Alarms"
  type        = string
  default     = "k8s-lab"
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

variable "min_size" {
  description = "Minimum number of instances in ASG"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances in ASG"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired number of instances in ASG"
  type        = number
  default     = 1
}

variable "cpu_threshold" {
  description = "CPU utilization threshold percentage for CloudWatch alarm"
  type        = number
  default     = 70
}
