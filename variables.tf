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
