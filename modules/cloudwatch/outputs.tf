output "alarm_arn" {
  description = "ARN of the CloudWatch CPU alarm"
  value       = aws_cloudwatch_metric_alarm.cpu_high.arn
}
