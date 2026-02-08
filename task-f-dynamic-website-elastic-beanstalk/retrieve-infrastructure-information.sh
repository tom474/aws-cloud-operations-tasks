#!/bin/bash

# Retrieve and display infrastructure information from the CloudFormation stack
aws cloudformation describe-stacks \
  --stack-name TaskE-DynamicWebsite \
  --query "Stacks[0].Outputs[?OutputKey=='RDSEndpoint'].OutputValue" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations

aws ec2 describe-vpcs \
  --filters "Name=tag:Name,Values=TaskE-VPC" \
  --query "Vpcs[0].VpcId" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations

aws ec2 describe-subnets \
  --filters "Name=tag:Name,Values=TaskE-Public-Subnet-*" \
  --query "Subnets[*].SubnetId" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations

aws ec2 describe-security-groups \
  --filters "Name=tag:Name,Values=TaskE-EC2-SG" \
  --query "SecurityGroups[0].GroupId" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations