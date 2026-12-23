variable "aws_region" {
  description = "AWS region for provisioning resources"
  type        = string
  default     = "ap-southeast-2"
}

variable "vpc_id" {
  description = "VPC ID where the Security Group will be created"
  type        = string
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

variable "subnet_ids" {
  description = "List of subnet IDs for the Auto Scaling Group"
  type        = list(string)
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
