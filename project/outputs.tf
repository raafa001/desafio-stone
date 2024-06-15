output "sqs_queue_url" {
  value       = module.sqs.queue_url
}

output "cloudwatch_alarm_arn" {
  value       = module.cloudwatch.alarm_arn
}
