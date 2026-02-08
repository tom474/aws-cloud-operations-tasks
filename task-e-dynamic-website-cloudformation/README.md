# Task E: Dynamic Website with CloudFormation

## Files

- `upload-source-code-to-s3.sh` - Create S3 bucket and upload website source code
- `deploy-cloudformation-stack.sh` - Deploy CloudFormation stack
- `cloudformation-template.yaml` - CloudFormation template for infrastructure
- `parameters.json` - Parameters for CloudFormation stack
- `user-data.sh` - Bootstrap script for EC2 instances
- `dynamic-website/` - PHP website files (CRUD application)

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- Region: us-east-1

## Steps

### 1. Upload Source Code to S3

```bash
./upload-source-code-to-s3.sh
```

Creates S3 bucket `cosc2825-s3974735-dynamic-website` and uploads user data script and dynamic website files.

### 2. Deploy CloudFormation Stack

```bash
./deploy-cloudformation-stack.sh
```

Deploys CloudFormation stack named "TaskE-DynamicWebsite" with VPC, subnets, security groups, RDS database, load balancer, and auto-scaling EC2 instances.

### 3. Access Website

After stack creation is complete, access the website using the load balancer DNS name from the CloudFormation outputs:

```
http://<load-balancer-dns-name>
```

## Clean Up

To delete resources:

```bash
# Delete CloudFormation stack
aws cloudformation delete-stack --stack-name TaskE-DynamicWebsite --profile s3974735-cloud-operations

# Wait for stack deletion
aws cloudformation wait stack-delete-complete --stack-name TaskE-DynamicWebsite --profile s3974735-cloud-operations

# Empty and delete S3 bucket
aws s3 rm s3://cosc2825-s3974735-dynamic-website --recursive --profile s3974735-cloud-operations
aws s3 rb s3://cosc2825-s3974735-dynamic-website --profile s3974735-cloud-operations
```
