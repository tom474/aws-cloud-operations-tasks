#!/bin/bash

# Deploy the CloudFormation stack for the dynamic website
aws cloudformation create-stack \
  --stack-name TaskE-DynamicWebsite \
  --template-body file://cloudformation-template.yaml \
  --parameters file://parameters.json \
  --capabilities CAPABILITY_IAM \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Display the status of the CloudFormation stack
aws cloudformation describe-stacks \
  --stack-name TaskE-DynamicWebsite \
  --query "Stacks[0].StackStatus" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Display the outputs of the CloudFormation stack
aws cloudformation describe-stacks \
  --stack-name TaskE-DynamicWebsite \
  --query "Stacks[0].Outputs" \
  --output table \
  --region us-east-1 \
  --profile s3974735-cloud-operations