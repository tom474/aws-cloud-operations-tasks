#!/bin/bash

# Configure lifecycle rules for the S3 bucket "cosc2825-s3974735.site"
aws s3api put-bucket-lifecycle-configuration \
  --bucket cosc2825-s3974735.site \
  --lifecycle-configuration file://lifecycle-policy.json \
  --profile s3974735-cloud-operations

# Verify the lifecycle configuration has been applied
aws s3api get-bucket-lifecycle-configuration \
  --bucket cosc2825-s3974735.site \
  --profile s3974735-cloud-operations