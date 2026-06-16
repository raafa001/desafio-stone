import json
import logging
import os
from typing import Any, Dict

import boto3
from botocore.exceptions import ClientError

try:
    from dotenv import load_dotenv

    load_dotenv()
except ImportError:
    pass

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def get_queue_url() -> str:
    queue_url = os.getenv(
        "SQS_QUEUE_URL",
        "https://sqs.us-east-1.amazonaws.com/797780456133/fila-stone",
    )
    if not queue_url:
        raise ValueError("SQS_QUEUE_URL is not set")
    return queue_url


def consume_message(max_messages: int = 1) -> list[Dict[str, Any]]:
    sqs = boto3.client("sqs", region_name=os.getenv("AWS_REGION", "us-east-1"))
    queue_url = get_queue_url()

    processed: list[Dict[str, Any]] = []

    try:
        response = sqs.receive_message(
            QueueUrl=queue_url,
            MaxNumberOfMessages=max_messages,
            WaitTimeSeconds=int(os.getenv("SQS_WAIT_TIME", "10")),
        )
    except ClientError as e:
        logger.error("Failed to receive messages: %s", e)
        return processed

    messages = response.get("Messages", [])
    for message in messages:
        try:
            body = message.get("Body", "")
            receipt = message.get("ReceiptHandle", "")
            logger.info("Received message", extra={"message_body": body})

            sqs.delete_message(QueueUrl=queue_url, ReceiptHandle=receipt)
            logger.info("Deleted message", extra={"message_id": message.get("MessageId")})
            processed.append(message)
        except ClientError as e:
            logger.error("Failed to process message: %s", e)

    return processed


def lambda_handler(event: Dict[str, Any], context: Any) -> Dict[str, Any]:
    logger.info("Lambda consumer invoked", extra={"event": json.dumps(event)})
    messages = consume_message()
    return {
        "statusCode": 200,
        "body": json.dumps({"processed": len(messages)}),
    }


if __name__ == "__main__":
    consume_message()
