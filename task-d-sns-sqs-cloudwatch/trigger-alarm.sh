#!/bin/bash

# Send two test messages to the SQS queue "LabQueue" and then receive them
aws sqs send-message \
  --queue-url https://sqs.us-east-1.amazonaws.com/748776560001/LabQueue \
  --message-body "Test message 1" \
  --profile s3974735-cloud-operations

aws sqs send-message \
  --queue-url https://sqs.us-east-1.amazonaws.com/748776560001/LabQueue \
  --message-body "Test message 2" \
  --profile s3974735-cloud-operations

aws sqs receive-message \
 --queue-url https://sqs.us-east-1.amazonaws.com/748776560001/LabQueue \
 --max-number-of-messages 2 \
 --profile s3974735-cloud-operations