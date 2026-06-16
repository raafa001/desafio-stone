#!/bin/bash
set -euo pipefail

QUEUE_URL="${SQS_QUEUE_URL:-https://sqs.us-east-1.amazonaws.com/797780456133/fila-stone}"

if [ -z "${AWS_PROFILE:-}" ] && [ -z "${AWS_ACCESS_KEY_ID:-}" ]; then
    echo "Error: AWS credentials not configured. Set AWS_PROFILE or AWS_ACCESS_KEY_ID." >&2
    exit 1
fi

echo "Starting load test - sending 60 messages to SQS queue..."

for i in $(seq 1 60); do
    if ! aws sqs send-message \
        --queue-url "$QUEUE_URL" \
        --message-body "Hello SQS - ${i}" \
        --output text \
        --query 'MessageId' > /dev/null 2>&1; then
        echo "Error: Failed to send message ${i}" >&2
    fi
done

echo "Load test completed. 60 messages sent to ${QUEUE_URL}"
