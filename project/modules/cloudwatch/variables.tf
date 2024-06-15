variable "alarm_name" {
  type        = string
}

variable "evaluation_periods" {
  description = "Tempo tolerável até disparar o alarme."
  type        = number
}

variable "period" {
  description = "Tempo de duração do alarme"
  type        = number
}

variable "statistic" {
  description = "Métrica que é avaliada"
  type        = string
}

variable "threshold" {
  type        = number
}

variable "alarm_description" {
  type        = string
}

variable "alarm_actions" {
  type        = string
}

variable "topic_name" {
  type        = string
}

variable "email" {
  type        = string
}

variable "queue_name" {
  type        = string
}

variable "consumer_lambda_name" {
  type        = string
}

variable "producer_lambda_name" {
  type        = string
}
