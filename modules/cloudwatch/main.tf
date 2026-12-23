resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = var.alarm_name
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = var.evaluation_periods
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = var.period
  statistic           = "Average"
  threshold           = var.cpu_threshold
  alarm_description   = "Triggers when average CPU utilization >= ${var.cpu_threshold}% on ${var.asg_name}"

  dimensions = {
    AutoScalingGroupName = var.asg_name
  }
}
