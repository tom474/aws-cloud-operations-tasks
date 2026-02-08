#!/bin/bash

# Get the ARN of the IAM role named "LabRole"
aws iam get-role \
  --role-name LabRole \
  --query "Role.Arn" \
  --output text \
  --profile s3974735-cloud-operations

# Create a replication configuration JSON file
aws s3api put-bucket-replication \
  --bucket cosc2825-s3974735.site \
  --replication-configuration file://replication-config.json \
  --profile s3974735-cloud-operations

# Apply the replication configuration to the S3 bucket
aws s3api put-bucket-replication \
  --bucket cosc2825-s3974735.site \
  --profile s3974735-cloud-operations