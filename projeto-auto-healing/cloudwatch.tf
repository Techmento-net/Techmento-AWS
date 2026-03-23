resource "aws_cloudwatch_metric_alarm" "alarme_cpu" {
  alarm_name          = "cw-alarm-${local.name_prefix}-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "1"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "60"
  statistic           = "Average"
  threshold           = "60"
  alarm_description   = "Alerta Techmento: CPU do Auto Scaling ultrapassou 60%."
  alarm_actions       = [aws_sns_topic.alerta.arn]

  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.asg.name
  }

  tags = local.common_tags
}