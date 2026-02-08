#!/bin/bash

# Deploy a CloudFormation stack that sets up SNS, SQS, and CloudWatch Alarm
aws cloudformation create-stack \
  --stack-name TaskG-SNS-SQS-Alarm \
  --template-body file://cloudformation-template.yaml \
  --parameters ParameterKey=EmailAddress,ParameterValue=s3974735@rmit.edu.vn \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Display the outputs of the stack creation
aws cloudformation describe-stacks \
  --stack-name TaskG-SNS-SQS-Alarm \
  --query "Stacks[0].Outputs[?OutputKey=='SQSQueueUrl'].OutputValue" \
  --output text \
  --region us-east-1 \
  --profile s3974735-cloud-operations