output "queue_name" {
  value = aws_sqs_queue.fila_stone.name
}

output "queue_url" {
  value = aws_sqs_queue.fila_stone.id
}

output "queue_arn" {
  value = aws_sqs_queue.fila_stone.arn
}