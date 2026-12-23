output "security_group_id" {
  description = "ID of the created Security Group"
  value       = module.security_group.security_group_id
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = module.asg.asg_name
}

output "launch_template_id" {
  description = "ID of the Launch Template"
  value       = module.asg.launch_template_id
}

output "cloudwatch_alarm_arn" {
  description = "ARN of the CloudWatch CPU alarm"
  value       = module.cloudwatch.alarm_arn
}
