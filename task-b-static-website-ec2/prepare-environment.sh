#!/bin/bash

# Create a VPC
aws ec2 create-vpc \
  --cidr-block 10.0.0.0/16 \
  --tag-specifications 'ResourceType=vpc,Tags=[{Key=Name,Value=s3974735-taskb-vpc}]' \
  --profile s3974735-cloud-operations

# Create a public subnet in the VPC
aws ec2 create-subnet \
  --vpc-id vpc-0f63af14e7a3a5caa \
  --cidr-block 10.0.1.0/24 \
  --availability-zone us-east-1a \
  --tag-specifications 'ResourceType=subnet,Tags=[{Key=Name,Value=s3974735-taskb-public-subnet}]' \
  --profile s3974735-cloud-operations

# Enable auto-assign public IP on the subnet
aws ec2 modify-subnet-attribute \
  --subnet-id subnet-008eb9e1a3cde09f0 \
  --map-public-ip-on-launch \
  --profile s3974735-cloud-operations

# Create and attach an Internet Gateway to the VPC
aws ec2 create-internet-gateway \
  --tag-specifications 'ResourceType=internet-gateway,Tags=[{Key=Name,Value=s3974735-taskb-igw}]' \
  --profile s3974735-cloud-operations

# Attach the Internet Gateway to the VPC
aws ec2 attach-internet-gateway \
  --internet-gateway-id igw-04eb345b46c6f305a \
  --vpc-id vpc-0f63af14e7a3a5caa \
  --profile s3974735-cloud-operations

# Create a route table for the public subnet
aws ec2 create-route-table \
  --vpc-id vpc-0f63af14e7a3a5caa \
  --tag-specifications 'ResourceType=route-table,Tags=[{Key=Name,Value=s3974735-taskb-public-rt}]' \
  --profile s3974735-cloud-operations

# Create a route to the Internet Gateway
aws ec2 create-route \
  --route-table-id rtb-0e22a44655eb0f524 \
  --destination-cidr-block 0.0.0.0/0 \
  --gateway-id igw-04eb345b46c6f305a \
  --profile s3974735-cloud-operations

# Associate the route table with the public subnet
aws ec2 associate-route-table \
  --route-table-id rtb-0e22a44655eb0f524 \
  --subnet-id subnet-008eb9e1a3cde09f0 \
  --profile s3974735-cloud-operations

# Create a security group for the EC2 instance
aws ec2 create-security-group \
  --group-name s3974735-taskb-web-sg \
  --description "Security group for Task B EC2 web server" \
  --vpc-id vpc-0f63af14e7a3a5caa \
  --profile s3974735-cloud-operations

# Authorize inbound HTTP (port 80) and SSH (port 22) traffic to the security group
aws ec2 authorize-security-group-ingress \
  --group-id sg-09eeaf7a213763961 \
  --protocol tcp \
  --port 80 \
  --cidr 0.0.0.0/0 \
  --profile s3974735-cloud-operations

aws ec2 authorize-security-group-ingress \
  --group-id sg-09eeaf7a213763961 \
  --protocol tcp \
  --port 22 \
  --cidr 0.0.0.0/0 \
  --profile s3974735-cloud-operations