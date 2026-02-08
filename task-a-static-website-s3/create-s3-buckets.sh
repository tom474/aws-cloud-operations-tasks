#!/bin/bash

# Create an S3 bucket for hosting the static website in the us-east-1 region
aws s3 mb s3://cosc2825-s3974735.site \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Create an S3 bucket for backups in the us-west-2 region
aws s3 mb s3://cosc2825-s3974735-backup \
  --region us-west-2 \
  --profile s3974735-cloud-operations

# List all S3 buckets to verify creation
aws s3 ls --profile s3974735-cloud-operations