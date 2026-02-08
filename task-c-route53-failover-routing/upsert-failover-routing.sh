#!/bin/bash

# Start the EC2 instance
aws ec2 start-instances \
 --instance-ids i-091f41660d97aeab3 \
 --profile s3974735-cloud-operations

# Wait for the instance to be in running state
aws ec2 describe-instances \
  --instance-ids i-091f41660d97aeab3 \
  --query "Reservations[0].Instances[0].PublicIpAddress" \
  --output text \
  --profile s3974735-cloud-operations

# Create a new health check with updated settings
aws route53 create-health-check \
  --caller-reference "task-c-healthcheck-$(date +%s)" \
  --health-check-config file://updated-health-check.json \
  --profile s3974735-cloud-operations

# Update the primary failover record set with the new health check
aws route53 change-resource-record-sets \
  --hosted-zone-id /hostedzone/Z0201827ZPPY1RE115 \
  --change-batch file://upsert-failover-primary.json \
  --profile s3974735-cloud-operations