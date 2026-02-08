# Task B: Static Website with EC2

## Files

- `prepare-environment.sh` - Set up VPC, subnet, internet gateway, route table, and security group
- `launch-ec2-instance.sh` - Create SSH key pair and launch EC2 instance
- `user-data.sh` - Bootstrap script to install Apache and deploy website

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- S3 bucket with website files: `cosc2825-s3974735.site`

## Steps

### 1. Prepare Environment
```bash
./prepare-environment.sh
```
Creates VPC, public subnet, internet gateway, route table, and security group for the EC2 instance.

### 2. Launch EC2 Instance
```bash
./launch-ec2-instance.sh
```
Creates SSH key pair and launches EC2 instance with user data script to automatically set up web server.

### 3. Access Website
After instance is running, access the website using the public IP address:
```
http://<instance-public-ip>
```

## Clean Up

To delete resources:

```bash
# Terminate EC2 instance
aws ec2 terminate-instances --instance-ids <instance-id> --profile s3974735-cloud-operations

# Delete key pair
aws ec2 delete-key-pair --key-name s3974735-taskb-key --profile s3974735-cloud-operations
rm s3974735-taskb-key.pem

# Delete security group
aws ec2 delete-security-group --group-id <security-group-id> --profile s3974735-cloud-operations

# Detach and delete internet gateway
aws ec2 detach-internet-gateway --internet-gateway-id <igw-id> --vpc-id <vpc-id> --profile s3974735-cloud-operations
aws ec2 delete-internet-gateway --internet-gateway-id <igw-id> --profile s3974735-cloud-operations

# Delete subnet
aws ec2 delete-subnet --subnet-id <subnet-id> --profile s3974735-cloud-operations

# Delete VPC
aws ec2 delete-vpc --vpc-id <vpc-id> --profile s3974735-cloud-operations
```
