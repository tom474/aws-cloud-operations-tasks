#!/bin/bash

# Create an SNS topic for health check notifications
aws sns create-topic \
  --name s3974735-taskc-healthcheck \
  --profile s3974735-cloud-operations

# Subscribe an email endpoint to the SNS topic
aws sns subscribe \
  --topic-arn arn:aws:sns:us-east-1:748776560001:s3974735-taskc-healthcheck \
  --protocol email \
  --notification-endpoint s3974735@rmit.edu.vn \
  --profile s3974735-cloud-operations

# Create a Route 53 health check using the configuration in health-check.json
aws route53 create-health-check \
  --caller-reference "task-c-healthcheck-$(date +%s)" \
  --health-check-config file://health-check.json \
  --profile s3974735-cloud-operations

# Create a CloudWatch alarm for the health check using the configuration in healthcheck-alarm.json
aws cloudwatch put-metric-alarm \
  --cli-input-json file://healthcheck-alarm.json \
  --profile s3974735-cloud-operations