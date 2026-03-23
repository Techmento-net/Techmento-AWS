resource "aws_sns_topic" "alerta" {
  name = "sns-${local.name_prefix}-alertas"
  tags = local.common_tags
}

resource "aws_sns_topic_subscription" "email_noc" {
  topic_arn = aws_sns_topic.alerta.arn
  protocol  = "email"
  endpoint  = var.alert_email
}