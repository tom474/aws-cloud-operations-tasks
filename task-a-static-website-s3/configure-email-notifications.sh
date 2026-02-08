#!/bin/bash

# Create an SNS topic for S3 notifications
aws sns create-topic \
  --name s3974735-s3-notifications \
  --profile s3974735-cloud-operations

# Subscribe an email endpoint to the SNS topic
aws sns subscribe \
  --topic-arn arn:aws:sns:us-east-1:748776560001:s3974735-s3-notifications \
  --protocol email \
  --notification-endpoint s3974735@rmit.edu.vn \
  --profile s3974735-cloud-operations

# Set the SNS topic policy to allow S3 to publish notifications
aws sns set-topic-attributes \
  --topic-arn arn:aws:sns:us-east-1:748776560001:s3974735-s3-notifications \
  --attribute-name Policy \
  --attribute-value file://sns-topic-policy.json \
  --profile s3974735-cloud-operations

# Configure S3 bucket to send notifications to the SNS topic on object creation
aws s3api put-bucket-notification-configuration \
  --bucket cosc2825-s3974735.site \
  --notification-configuration file://s3-notification.json \
  --profile s3974735-cloud-operations

# Test the configuration by uploading and deleting a test file
echo "Test notification" > test.txt
aws s3 cp test.txt s3://cosc2825-s3974735.site \
  --profile s3974735-cloud-operations
aws s3 rm s3://cosc2825-s3974735.site/test.txt \
  --profile s3974735-cloud-operations