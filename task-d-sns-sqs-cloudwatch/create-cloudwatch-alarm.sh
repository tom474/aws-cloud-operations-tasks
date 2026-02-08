#!/bin/bash

# Create a CloudWatch alarm for the SQS queue "LabQueue" using the configuration in alarm-sqs.jsonS
aws cloudwatch put-metric-alarm \
  --cli-input-json file://alarm-sqs.json \
  --profile s3974735-cloud-operations