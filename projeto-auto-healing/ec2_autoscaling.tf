resource "aws_launch_template" "template" {
  name_prefix   = "lt-${local.name_prefix}-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = "t4g.micro"

  user_data = base64encode(<<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo yum install -y stress
              EOF
  )
  tags = local.common_tags
}

resource "aws_autoscaling_group" "asg" {
  name             = "asg-${local.name_prefix}"
  desired_capacity = 1
  max_size         = 2
  min_size         = 1

  vpc_zone_identifier = data.aws_subnets.default.ids

  launch_template {
    id      = aws_launch_template.template.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "EC2-${local.name_prefix}-Web"
    propagate_at_launch = true
  }
}

resource "aws_autoscaling_policy" "escala_cpu" {
  name                   = "escala-cpu-${local.name_prefix}"
  autoscaling_group_name = aws_autoscaling_group.asg.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 60.0
  }
}