#!/bin/bash

# Create an S3 bucket and upload source code for the dynamic website
aws s3 mb s3://cosc2825-s3974735-dynamic-website \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Upload user-data.sh and dynamic website source code to the S3 bucket
aws s3 cp task-e/user-data.sh s3://cosc2825-s3974735-dynamic-website/user-data.sh \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Upload the entire dynamic-website directory recursively
aws s3 cp dynamic-website/ s3://cosc2825-s3974735-dynamic-website/dynamic-website/ \
  --recursive \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# List the contents of the S3 bucket to verify the upload
aws s3 ls s3://cosc2825-s3974735-dynamic-website/ \
  --recursive \
  --region us-east-1 \
  --profile s3974735-cloud-operations