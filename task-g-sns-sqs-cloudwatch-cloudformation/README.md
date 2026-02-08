# Task G: SNS, SQS, and CloudWatch Alarm with CloudFormation

## Files

- `deploy-cloudformation-stack.sh` - Deploy CloudFormation stack for SNS, SQS, and CloudWatch alarm
- `trigger-alarm.sh` - Send test messages to trigger the alarm
- `cloudformation-template.yaml` - CloudFormation template defining SNS topic, SQS queue, and CloudWatch alarm

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- Email: s3974735@rmit.edu.vn
- Region: us-east-1

## Steps

### 1. Deploy CloudFormation Stack

```bash
./deploy-cloudformation-stack.sh
```

Deploys CloudFormation stack "TaskG-SNS-SQS-Alarm" that creates SNS topic with email subscription, SQS queue, and CloudWatch alarm.

### 2. Trigger Alarm

```bash
./trigger-alarm.sh
```

Sends test messages to the SQS queue to trigger the CloudWatch alarm and verify the setup.

## Clean Up

To delete resources:

```bash
# Delete CloudFormation stack
aws cloudformation delete-stack \
  --stack-name TaskG-SNS-SQS-Alarm \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Wait for stack deletion
aws cloudformation wait stack-delete-complete \
  --stack-name TaskG-SNS-SQS-Alarm \
  --region us-east-1 \
  --profile s3974735-cloud-operations
```
