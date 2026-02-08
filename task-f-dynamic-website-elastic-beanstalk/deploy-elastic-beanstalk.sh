#!/bin/bash

# Deploy the application to AWS Elastic Beanstalk
aws elasticbeanstalk create-environment \
  --application-name TaskF-TaskManager \
  --environment-name TaskF-Production \
  --version-label v1 \
  --solution-stack-name "64bit Amazon Linux 2023 v4.9.0 running PHP 8.5" \
  --option-settings file://option-settings.json \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Verify the deployment status
aws elasticbeanstalk describe-environments \
  --application-name TaskF-TaskManager \
  --environment-names TaskF-Production \
  --query "Environments[0].[Status,Health,CNAME]" \
  --output table \
  --region us-east-1 \
  --profile s3974735-cloud-operations