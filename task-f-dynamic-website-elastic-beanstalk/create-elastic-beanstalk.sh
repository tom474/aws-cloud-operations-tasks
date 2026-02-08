#!/bin/bash

# Create Elastic Beanstalk application
aws elasticbeanstalk create-application \
  --application-name TaskF-TaskManager \
  --description "Task Manager PHP Application for Task F" \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Upload application bundle to S3
aws s3 cp app-bundle.zip s3://cosc2825-s3974735-dynamic-website/task-f/app-bundle.zip \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Create a new application version for the Elastic Beanstalk application
aws elasticbeanstalk create-application-version \
  --application-name TaskF-TaskManager \
  --version-label v1 \
  --source-bundle S3Bucket=cosc2825-s3974735-dynamic-website,S3Key=task-f/app-bundle.zip \
  --region us-east-1 \
  --profile s3974735-cloud-operations