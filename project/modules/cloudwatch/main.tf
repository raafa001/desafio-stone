resource "aws_cloudwatch_metric_alarm" "sqs_alarm" {
  alarm_name          = var.alarm_name
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = var.evaluation_periods
  metric_name         = "ApproximateNumberOfMessagesVisible"
  namespace           = "AWS/SQS"
  period              = var.period
  statistic           = var.statistic
  threshold           = var.threshold
  alarm_description   = var.alarm_description
  actions_enabled     = true

  dimensions = {
    QueueName = var.queue_name
  }

  alarm_actions = [var.alarm_actions]
}

resource "aws_sns_topic" "topic_stone" {
  name = var.topic_name
}

resource "aws_sns_topic_subscription" "subscription" {
  topic_arn = aws_sns_topic.topic_stone.arn
  protocol  = "email"
  endpoint  = var.email
}

resource "aws_cloudwatch_dashboard" "monitoramento_teste_stone" {
  dashboard_name = "MonitoramentoTesteStone"
  dashboard_body = jsonencode({
    widgets = [
      {
        "type": "metric",
        "x": 0,
        "y": 0,
        "width": 12,
        "height": 6,
        "properties": {
          "metrics": [
            ["AWS/SQS", "NumberOfMessagesReceived", "QueueName", var.queue_name]
          ],
          "view": "timeSeries",
          "stacked": false,
          "region": "us-east-1",
          "period": 300,
          "stat": "Average",
          "title": "Number of Messages Received"
        }
      },
      {
        "type": "metric",
        "x": 0,
        "y": 7,
        "width": 12,
        "height": 6,
        "properties": {
          "metrics": [
            ["AWS/SQS", "ApproximateAgeOfOldestMessage", "QueueName", var.queue_name]
          ],
          "view": "timeSeries",
          "stacked": false,
          "region": "us-east-1",
          "period": 300,
          "stat": "Average",
          "title": "Approximate Age of Oldest Message"
        }
      },
      {
        "type": "metric",
        "x": 0,
        "y": 14,
        "width": 12,
        "height": 6,
        "properties": {
          "metrics": [
            ["AWS/SQS", "NumberOfMessagesDeleted", "QueueName", var.queue_name]
          ],
          "view": "timeSeries",
          "stacked": false,
          "region": "us-east-1",
          "period": 300,
          "stat": "Average",
          "title": "Number of Messages Deleted"
        }
      },
      {
        "type": "metric",
        "x": 0,
        "y": 21,
        "width": 12,
        "height": 6,
        "properties": {
          "metrics": [
            ["AWS/Lambda", "Invocations", "FunctionName", var.consumer_lambda_name],
            ["AWS/Lambda", "Errors", "FunctionName", var.consumer_lambda_name],
            ["AWS/Lambda", "Duration", "FunctionName", var.consumer_lambda_name],
            ["AWS/Lambda", "Throttles", "FunctionName", var.consumer_lambda_name],
            ["AWS/Lambda", "Invocations", "FunctionName", var.producer_lambda_name],
            ["AWS/Lambda", "Errors", "FunctionName", var.producer_lambda_name],
            ["AWS/Lambda", "Duration", "FunctionName", var.producer_lambda_name],
            ["AWS/Lambda", "Throttles", "FunctionName", var.producer_lambda_name]
          ],
          "view": "timeSeries",
          "stacked": false,
          "region": "us-east-1",
          "period": 300,
          "stat": "Average",
          "title": "Lambda Invocations, Errors, Duration, Throttles"
        }
      },
      {
        "type": "metric",
        "x": 0,
        "y": 28,
        "width": 12,
        "height": 6,
        "properties": {
          "metrics": [
            ["AWS/CloudWatch", "AlarmStateTriggered", "AlarmName", var.alarm_name],
            ["AWS/CloudWatch", "AlarmTriggered", "AlarmName", var.alarm_name]
          ],
          "view": "timeSeries",
          "stacked": false,
          "region": "us-east-1",
          "period": 300,
          "stat": "Average",
          "title": "CloudWatch Alarm Activations"
        }
      }
    ]
  })
}
