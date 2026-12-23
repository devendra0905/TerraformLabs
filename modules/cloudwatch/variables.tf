variable "alarm_name" {
  description = "Name of the CloudWatch CPU alarm"
  type        = string
}

variable "asg_name" {
  description = "Auto Scaling Group name to monitor"
  type        = string
}

variable "cpu_threshold" {
  description = "CPU utilization threshold percentage"
  type        = number
  default     = 70
}

variable "evaluation_periods" {
  description = "Number of periods to evaluate"
  type        = number
  default     = 2
}

variable "period" {
  description = "Period in seconds"
  type        = number
  default     = 60
}
