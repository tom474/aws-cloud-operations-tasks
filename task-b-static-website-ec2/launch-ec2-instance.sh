#!/bin/bash

# Create a new key pair for SSH access and save it to a .pem file
aws ec2 create-key-pair \
  --key-name s3974735-taskb-key \
  --query "KeyMaterial" \
  --output text > s3974735-taskb-key.pem \
  --profile s3974735-cloud-operations

chmod 400 s3974735-taskb-key.pem

# Launch an EC2 instance with the specified configurations
aws ec2 run-instances \
  --image-id ami-068c0051b15cdb816 \
  --instance-type t3.micro \
  --key-name s3974735-taskb-key \
  --security-group-ids sg-09eeaf7a213763961 \
  --subnet-id subnet-008eb9e1a3cde09f0 \
  --associate-public-ip-address \
  --iam-instance-profile Name=LabInstanceProfile \
  --user-data file://user-data.sh \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=s3974735-taskb-web-server}]' \
  --profile s3974735-cloud-operations

# Verify the instance is running and get its public IP address
aws ec2 describe-instances \
  --instance-ids i-091f41660d97aeab3 \
  --query "Reservations[0].Instances[0].State.Name" \
  --output text \
  --profile s3974735-cloud-operations

aws ec2 describe-instances \
  --instance-ids i-091f41660d97aeab3 \
  --query "Reservations[0].Instances[0].PublicIpAddress" \
  --output text \
  --profile s3974735-cloud-operations

