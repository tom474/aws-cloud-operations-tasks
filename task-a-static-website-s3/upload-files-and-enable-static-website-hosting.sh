#!/bin/bash

# Upload files to the S3 bucket for static website hosting
aws s3 sync ./static-website s3://cosc2825-s3974735.site \
  --profile s3974735-cloud-operations

# Enable static website hosting on the S3 bucket
aws s3 website s3://cosc2825-s3974735.site \
  --index-document index.html \
  --error-document error.html \
  --profile s3974735-cloud-operations

# Configure the S3 bucket to allow public read access
aws s3api put-public-access-block \
  --bucket cosc2825-s3974735.site \
  --public-access-block-configuration BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false \
  --profile s3974735-cloud-operations

# Set the bucket policy to allow public read access to all objects
aws s3api put-bucket-policy \
  --bucket cosc2825-s3974735.site \
  --policy file://bucket-policy.json \
  --profile s3974735-cloud-operations

# Verify the uploaded files in the S3 bucket
aws s3 ls s3://cosc2825-s3974735-backup \
  --profile s3974735-cloud-operations