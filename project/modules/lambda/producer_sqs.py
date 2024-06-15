import boto3

def send_message(message):
    sqs = boto3.client('sqs', region_name='us-east-1')

    queue_url = 'https://sqs.us-east-1.amazonaws.com/797780456133/fila-stone'

    response = sqs.send_message(
        QueueUrl=queue_url,
        MessageBody=message
    )

    print(f"Sent message ID: {response['MessageId']}")

# adicionado para que o lambda pudesse trigar
def lambda_handler(event, context):
    send_message('Hello, SQS!')

if __name__ == "__main__":
    send_message('Hello, SQS!')
