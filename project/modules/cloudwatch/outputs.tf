output "alarm_arn" {
  value = aws_cloudwatch_metric_alarm.sqs_alarm.arn
}

output "dashboard_name" {
  value = aws_cloudwatch_dashboard.monitoramento_teste_stone.dashboard_name
}