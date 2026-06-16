import json
import logging
import os
from typing import Any, Dict, Optional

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


def send_message(message: str) -> Optional[str]:
    sqs = boto3.client("sqs", region_name=os.getenv("AWS_REGION", "us-east-1"))
    queue_url = get_queue_url()

    try:
        response = sqs.send_message(
            QueueUrl=queue_url,
            MessageBody=message,
        )
        message_id: str = response["MessageId"]
        logger.info("Sent message", extra={"message_id": message_id, "body": message})
        return message_id
    except ClientError as e:
        logger.error("Failed to send message: %s", e)
        return None


def lambda_handler(event: Dict[str, Any], context: Any) -> Dict[str, Any]:
    logger.info("Lambda producer invoked", extra={"event": json.dumps(event)})
    message_body = event.get("message", "Hello, SQS!")
    message_id = send_message(message_body)
    return {
        "statusCode": 200,
        "body": json.dumps({"messageId": message_id}),
    }


if __name__ == "__main__":
    send_message("Hello, SQS!")
