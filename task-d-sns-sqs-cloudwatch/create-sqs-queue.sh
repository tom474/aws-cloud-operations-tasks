#!/bin/bash

# Create an SQS queue named "LabQueue" in the us-east-1 region
aws sqs create-queue \
  --queue-name LabQueue \
  --profile s3974735-cloud-operations