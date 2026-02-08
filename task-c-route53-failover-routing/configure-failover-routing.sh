#!/bin/bash

# Create a Route 53 hosted zone for the domain cosc2825-s3974735.site
aws route53 create-hosted-zone \
  --name cosc2825-s3974735.site \
  --caller-reference "task-c-hosted-zone-$(date +%s)" \
  --profile s3974735-cloud-operations

# Configure failover routing by creating primary and secondary record sets
aws route53 change-resource-record-sets \
  --hosted-zone-id /hostedzone/Z0201827ZPPY1RE115 \
  --change-batch file://failover-primary.json \
  --profile s3974735-cloud-operations

# Configure failover routing by creating primary and secondary record sets
aws route53 change-resource-record-sets \
  --hosted-zone-id /hostedzone/Z0201827ZPPY1RE115 \
  --change-batch file://failover-secondary.json \
  --profile s3974735-cloud-operations

# Stop the EC2 instances used for primary and secondary endpoints
aws ec2 stop-instances \
  --instance-ids i-091f41660d97aeab3 \
  --profile s3974735-cloud-operations