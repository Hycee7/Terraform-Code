# Auto Scaling Group that will distribute our web servers across all available AZs in the private subnets.

resource "aws_autoscaling_group" "asg-template-asg01" {
  name_prefix      = "asg-template-asg01"
  min_size         = 3               # Minimum amount of EC2s per AZ
  max_size         = 9               # Maximum amount of EC2s per AZ
  desired_capacity = 6               # Desired amount of EC2s per AZ
  vpc_zone_identifier = [
    aws_subnet.private-us-east-2a.id,
    aws_subnet.private-us-east-2b.id,
    aws_subnet.private-us-east-2c.id
  ]
  health_check_type         = "ELB"
  health_check_grace_period = 300
  force_delete              = true
  target_group_arns         = [aws_lb_target_group.asg-template-tg01.arn]

  launch_template {
    id      = aws_launch_template.LT01.id 
    version = "$Latest"
  }

  enabled_metrics = ["GroupMinSize", "GroupMaxSize", "GroupDesiredCapacity", "GroupInServiceInstances", "GroupTotalInstances"]

  # Instance protection for launching
  initial_lifecycle_hook {
    name                  = "instance-protection-launch"
    lifecycle_transition  = "autoscaling:EC2_INSTANCE_LAUNCHING"
    default_result        = "CONTINUE"
    heartbeat_timeout     = 60
    notification_metadata = "{\"key\":\"value\"}"
  }

  # Instance protection for terminating
  initial_lifecycle_hook {
    name                 = "scale-in-protection"
    lifecycle_transition = "autoscaling:EC2_INSTANCE_TERMINATING"
    default_result       = "CONTINUE"
    heartbeat_timeout    = 300
  }

  tag {
    key                 = "Name"
    value               = "asg-template-asg-instance"
    propagate_at_launch = true
  }

  tag {
    key                 = "Purpose"
    value               = "Demo"
    propagate_at_launch = true
  }
}


# Auto Scaling Policy
resource "aws_autoscaling_policy" "asg-template-scaling-policy" {
  name                   = "asg-template-cpu-target"
  autoscaling_group_name = aws_autoscaling_group.asg-template-asg01.name

  policy_type               = "TargetTrackingScaling"
  estimated_instance_warmup = 120

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 75.0
  }
}

# Enabling instance scale-in protection
resource "aws_autoscaling_attachment" "asg-template-asg01-attachment" {
  autoscaling_group_name = aws_autoscaling_group.asg-template-asg01.name
  lb_target_group_arn    = aws_lb_target_group.asg-template-tg01.arn
}