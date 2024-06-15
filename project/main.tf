module "sqs" {
  source = "./modules/sqs"

  queue_name                  = "fila-stone"
  delay_seconds               = 0
  max_message_size            = 262144
  message_retention_seconds   = 86400
  receive_wait_time_seconds   = 0
  visibility_timeout_seconds  = 30
  max_receive_count           = 5
}

resource "aws_sns_topic" "sqs_alarm_topic_stone" {
  name = "sqs_alarm_topic_stone"
}

module "cloudwatch" {
  source = "./modules/cloudwatch"
  alarm_name          = "QuantidadeMensagemExcedida"
  evaluation_periods  = 1
  period              = 30
  statistic           = "Average"
  threshold           = 25
  alarm_description   = "Alarme acionado ao exceder 25 mensagens"
  queue_name          = module.sqs.queue_name
  alarm_actions       = aws_sns_topic.sqs_alarm_topic_stone.arn
  topic_name          = aws_sns_topic.sqs_alarm_topic_stone.name
  email               = "raafa001@gmail.com"
  consumer_lambda_name = aws_lambda_function.consumer_sqs.function_name
  producer_lambda_name = aws_lambda_function.producer_sqs.function_name
}

#module "lambda" {
#  source = "./modules/lambda"
#
#}
resource "aws_iam_role" "lambda_exec_role" {
  name = "lambda_exec_role"
  assume_role_policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [{
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }]
  })
  
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole",
    "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
  ]
}

resource "aws_lambda_function" "consumer_sqs" {
  filename         = "${path.module}/lambda_consumer_payload.zip"
  function_name    = "consumer_sqs"
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "consumer_sqs.lambda_handler"
  runtime          = "python3.8"
  source_code_hash = filebase64sha256("${path.module}/lambda_consumer_payload.zip")
  memory_size      = 128

  # Tempo limite em segundos
  timeout = 60

}

resource "aws_lambda_function" "producer_sqs" {
  filename         = "${path.module}/lambda_producer_payload.zip"
  function_name    = "producer_sqs"
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "producer_sqs.lambda_handler"
  runtime          = "python3.8"
  source_code_hash = filebase64sha256("${path.module}/lambda_producer_payload.zip")
  memory_size      = 128
  
  # Tempo limite em segundos
  timeout = 60

}

resource "aws_lambda_permission" "allow_sqs" {
  statement_id  = "AllowExecutionFromSQS"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.consumer_sqs.function_name
  principal     = "sqs.amazonaws.com"
  source_arn    = module.sqs.queue_arn
}

resource "aws_sqs_queue_policy" "sqs_policy" {
  queue_url = module.sqs.queue_url

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
      {
        "Effect": "Allow",
        "Principal": "*",
        "Action": "sqs:SendMessage",
        "Resource": module.sqs.queue_arn,
        "Condition": {
          "ArnEquals": {
            "aws:SourceArn": aws_lambda_function.consumer_sqs.arn
          }
        }
      }
    ]
  })
}

resource "aws_lambda_event_source_mapping" "sqs_lambda_trigger" {
  event_source_arn  = module.sqs.queue_arn
  function_name     = aws_lambda_function.consumer_sqs.arn
  batch_size        = 1
}