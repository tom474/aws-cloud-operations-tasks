#!/bin/bash

# Create an SNS topic named "TopicAlarm" in the us-east-1 region
aws sns create-topic \
  --name TopicAlarm \
  --profile s3974735-cloud-operations

# Subscribe an email endpoint to the "TopicAlarm" SNS topic
aws sns subscribe \
  --topic-arn arn:aws:sns:us-east-1:748776560001:TopicAlarm \
  --protocol email \
  --notification-endpoint s3974735@rmit.edu.vn \
  --profile s3974735-cloud-operations