# 🏗️ Architecture Document / Documento de Arquitetura

> **🇧🇷 PT-BR:** Diagrama e descrição da arquitetura do projeto.
>
> **🇺🇸 EN:** Architecture diagram and description.

---

## Diagrama / Diagram

```mermaid
graph TB
    subgraph "AWS Cloud"
        subgraph "SQS"
            Q[Main Queue<br/>fila-stone]
            DLQ[Dead Letter Queue<br/>fila-stone-dlq]
        end

        subgraph "Lambda"
            P[Producer<br/>producer_sqs]
            C[Consumer<br/>consumer_sqs]
        end

        subgraph "Monitoring"
            CW[CloudWatch<br/>Dashboard + Alarms]
            SNS[SNS Topic<br/>Email Notifications]
        end

        IAM[IAM Role<br/>lambda_exec_role]
    end

    subgraph "Developer / User"
        CLI[AWS CLI / Scripts]
    end

    CLI -->|SendMessage| Q
    Q -->|Trigger| C
    P -->|SendMessage| Q
    Q -->|Redrive Policy| DLQ
    Q -->|ApproximateNumberOfMessagesVisible| CW
    CW -->|Alarm State| SNS
    SNS -->|Email| User((Admin))
    C -->|DeleteMessage| Q

    IAM -.->|Permissions| P
    IAM -.->|Permissions| C
```

---

## Fluxo / Flow

### 🇧🇷 PT-BR

1. **Producer** (`producer_sqs`) envia mensagens para a fila SQS `fila-stone`
2. **Consumer** (`consumer_sqs`) é acionado pela fila e processa as mensagens
3. Mensagens não processadas após `maxReceiveCount` tentativas vão para a **DLQ**
4. **CloudWatch** monitora `ApproximateNumberOfMessagesVisible` e dispara alarmes
5. **SNS** notifica por e-mail quando o alarme é acionado
6. **Dashboard** CloudWatch exibe métricas de SQS e Lambda

### 🇺🇸 EN

1. **Producer** (`producer_sqs`) sends messages to the SQS queue `fila-stone`
2. **Consumer** (`consumer_sqs`) is triggered by the queue and processes messages
3. Unprocessed messages after `maxReceiveCount` attempts go to the **DLQ**
4. **CloudWatch** monitors `ApproximateNumberOfMessagesVisible` and triggers alarms
5. **SNS** sends email notifications when alarms trigger
6. **CloudWatch Dashboard** displays SQS and Lambda metrics

---

## Recursos / Resources

| Serviço / Service     | Recurso / Resource                   | Descrição / Description                           |
|-----------------------|--------------------------------------|---------------------------------------------------|
| SQS                   | `aws_sqs_queue.fila_stone`           | Main queue                                        |
| SQS                   | `aws_sqs_queue.dlq`                  | Dead Letter Queue                                 |
| Lambda                | `aws_lambda_function.consumer_sqs`   | Message consumer function                         |
| Lambda                | `aws_lambda_function.producer_sqs`   | Message producer function                         |
| IAM                   | `aws_iam_role.lambda_exec_role`      | Lambda execution role                             |
| CloudWatch            | `aws_cloudwatch_metric_alarm`        | Alarm for queue depth                             |
| CloudWatch            | `aws_cloudwatch_dashboard`           | Monitoring dashboard                              |
| SNS                   | `aws_sns_topic`                      | Notification topic                                |
| SNS                   | `aws_sns_topic_subscription`         | Email subscription                                |
