variable "queue_name" {
  type        = string
}

variable "delay_seconds" {
  description = "Tempo de espera de entrega das mensagens."
  type        = number
  default     = 0
}

variable "max_message_size" {
  type        = number
  default     = 262144
}

variable "message_retention_seconds" {
  description = "Tempo que o SQS guardará uma mensagem na fila."
  type        = number
  default     = 86400
}

variable "receive_wait_time_seconds" {
  description = "Tempo de espera para recebimento da mensagem"
  type        = number
  default     = 0
}

variable "visibility_timeout_seconds" {
  description = "The visibility timeout for the queue."
  type        = number
  default     = 30
}

variable "max_receive_count" {
  description = "Máximo de tentativas de recebimento/por mensagem até ela ser enviada para dead letter"
  type        = number
  default     = 5
}
