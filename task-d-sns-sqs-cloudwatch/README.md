# Task D: SNS, SQS, and CloudWatch Alarm

## Files

- `create-sns-topic.sh` - Create SNS topic and subscribe email endpoint
- `create-sqs-queue.sh` - Create SQS queue
- `create-cloudwatch-alarm.sh` - Create CloudWatch alarm for SQS queue
- `trigger-alarm.sh` - Send test messages to trigger the alarm
- `alarm-sqs.json` - CloudWatch alarm configuration

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- Email: s3974735@rmit.edu.vn

## Steps

### 1. Create SNS Topic

```bash
./create-sns-topic.sh
```

Creates SNS topic named "TopicAlarm" and subscribes email endpoint for notifications.

### 2. Create SQS Queue

```bash
./create-sqs-queue.sh
```

Creates SQS queue named "LabQueue" to receive messages.

### 3. Create CloudWatch Alarm

```bash
./create-cloudwatch-alarm.sh
```

Creates CloudWatch alarm to monitor the SQS queue and send notifications to SNS topic when triggered.

### 4. Trigger Alarm

```bash
./trigger-alarm.sh
```

Sends test messages to the SQS queue and receives them to verify the setup.

## Clean Up

To delete resources:

```bash
# Delete CloudWatch alarm
aws cloudwatch delete-alarms --alarm-names <alarm-name> --profile s3974735-cloud-operations

# Delete SQS queue
aws sqs delete-queue --queue-url https://sqs.us-east-1.amazonaws.com/748776560001/LabQueue --profile s3974735-cloud-operations

# Delete SNS topic
aws sns delete-topic --topic-arn arn:aws:sns:us-east-1:748776560001:TopicAlarm --profile s3974735-cloud-operations
```
