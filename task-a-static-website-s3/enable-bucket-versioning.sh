#!/bin/bash

# Enable versioning on the S3 buckets "cosc2825-s3974735.site" and "cosc2825-s3974735-backup"
aws s3api put-bucket-versioning \
  --bucket cosc2825-s3974735.site \
  --versioning-configuration Status=Enabled \
  --profile s3974735-cloud-operations

# Verify versioning status for both buckets
aws s3api get-bucket-versioning \
  --bucket cosc2825-s3974735.site \
  --profile s3974735-cloud-operations

# Enable versioning on the backup bucket
aws s3api put-bucket-versioning \
  --bucket cosc2825-s3974735-backup \
  --versioning-configuration Status=Enabled \
  --profile s3974735-cloud-operations

# Verify versioning status for the backup bucket
aws s3api get-bucket-versioning \
  --bucket cosc2825-s3974735-backup \
  --profile s3974735-cloud-operations