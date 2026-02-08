# AWS Cloud Operations Tasks

This repository contains practical implementations of AWS cloud operations and infrastructure management tasks. Each task demonstrates hands-on experience with AWS services for hosting websites, implementing high availability, infrastructure automation, and monitoring solutions.

## Overview

This project explores seven core AWS operational scenarios:
- **S3 Static Hosting**: Static website deployment with versioning, lifecycle policies, and cross-region replication
- **EC2 Web Hosting**: Dynamic infrastructure setup with VPC, subnets, and EC2 instances
- **Route 53 Failover**: DNS failover routing with health checks and CloudWatch alarms
- **Messaging & Monitoring**: SNS, SQS, and CloudWatch integration for alerting
- **CloudFormation**: Infrastructure as Code for automated dynamic website deployment
- **Elastic Beanstalk**: Platform as a Service for simplified application deployment
- **IaC Automation**: CloudFormation templates for messaging and monitoring infrastructure

## Project Structure

```
aws-cloud-operations-tasks/
├── task-a-static-website-s3/                   # Task A: Static Website with S3
├── task-b-static-website-ec2/                  # Task B: Static Website with EC2
├── task-c-route53-failover-routing/            # Task C: Route 53 Failover Routing
├── task-d-sns-sqs-cloudwatch/                  # Task D: SNS, SQS, and CloudWatch Alarm
├── task-e-dynamic-website-cloudformation/      # Task E: Dynamic Website with CloudFormation
├── task-f-dynamic-website-elastic-beanstalk/   # Task F: Dynamic Website with Elastic Beanstalk
├── task-g-sns-sqs-cloudwatch-cloudformation/   # Task G: SNS, SQS, and CloudWatch Alarm with CloudFormation
├── README.md
└── s3974735_a2.pdf
```

## Prerequisites

Before getting started, ensure you have the following:

- **AWS Account**: Active AWS account with appropriate permissions
- **AWS CLI**: For command-line interaction with AWS services
- **Bash**: For running shell scripts

## Installation & Setup

### 1. Install AWS CLI

The AWS Command Line Interface (AWS CLI) is required to interact with AWS services programmatically from
the local machine. Follow the steps in the AWS documentation to install the AWS CLI:
https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html

After installation, verify the AWS CLI installation:

```bash
aws --version
aws help
```

### 2. Configure AWS Credentials

Configure the AWS CLI with your credentials using the following command:

```bash
aws configure --profile your-profile-name
```

Replace `your-profile-name` with a name you choose for your AWS profile. You will be prompted to enter your AWS Access Key ID, Secret Access Key, default region name, and output format.

```
AWS Access Key ID [None]: YOUR_ACCESS_KEY_ID
AWS Secret Access Key [None]: YOUR_SECRET_ACCESS_KEY
Default region name [None]: us-east-1
Default output format [None]: json
```

### 3. Verify AWS Connection

After configuring the AWS CLI, verify the connection:

```bash
aws sts get-caller-identity --profile your-profile-name
```

## Getting Started

Each task folder contains its own README file with detailed step-by-step instructions. Follow these steps:

### 1. Navigate to a Task Folder

```bash
cd task-a-static-website-s3    # Or any other task folder
```

### 2. Read the Task README

Each task folder has a `README.md` file with:
- Prerequisites for that specific task
- Step-by-step execution instructions
- Expected outputs
- Clean-up commands

### 3. Follow the Steps

Execute the scripts in the order specified in the task's README file.

**Example: Task A (S3 Static Website)**

```bash
cd task-a-static-website-s3
cat README.md                                # Read the instructions
./create-s3-buckets.sh
./enable-bucket-versioning.sh
# ... continue following the README steps
```

**Important**: Always refer to the individual task README files for accurate and complete instructions.

**Note**: Ensure AWS credentials are properly configured with profile `s3974735-cloud-operations` before running any scripts.

## Task Descriptions

Each task below has a dedicated README with detailed instructions. Click the links to view step-by-step guides.

### Task A: Static Website with S3
Implement S3 static website hosting with versioning, lifecycle policies, cross-region replication, and email notifications.
- Create S3 buckets with versioning
- Configure lifecycle rules for object management
- Set up cross-region backup
- Enable static website hosting

📖 **[View Task A README](task-a-static-website-s3/README.md)**

### Task B: Static Website with EC2
Deploy a static website on EC2 instances with custom VPC infrastructure.
- Create VPC, subnets, and internet gateway
- Launch EC2 instances with user data scripts
- Configure security groups and routing

📖 **[View Task B README](task-b-static-website-ec2/README.md)**

### Task C: Route 53 Failover Routing
Implement DNS failover routing with health checks and CloudWatch monitoring.
- Configure Route 53 hosted zones
- Set up primary and secondary failover records
- Create health checks with CloudWatch alarms

📖 **[View Task C README](task-c-route53-failover-routing/README.md)**

### Task D: SNS, SQS, and CloudWatch Alarm
Build a messaging and monitoring architecture using SNS, SQS, and CloudWatch.
- Create SNS topics and SQS queues
- Configure CloudWatch alarms
- Set up email notifications

📖 **[View Task D README](task-d-sns-sqs-cloudwatch/README.md)**

### Task E: Dynamic Website with CloudFormation
Deploy a full-stack dynamic website using CloudFormation templates.
- Create infrastructure with CloudFormation (VPC, RDS, EC2, ALB)
- Deploy PHP application with auto-scaling
- Configure load balancing and database connections

📖 **[View Task E README](task-e-dynamic-website-cloudformation/README.md)**

### Task F: Dynamic Website with Elastic Beanstalk
Deploy the same dynamic website using AWS Elastic Beanstalk for simplified management.
- Create Elastic Beanstalk application
- Deploy PHP application with automated scaling
- Leverage existing infrastructure from Task E

📖 **[View Task F README](task-f-dynamic-website-elastic-beanstalk/README.md)**

### Task G: SNS, SQS, and CloudWatch with CloudFormation
Automate the messaging and monitoring setup from Task D using CloudFormation.
- Deploy SNS, SQS, and CloudWatch using IaC
- Implement stack-based resource management
- Automate infrastructure provisioning

📖 **[View Task G README](task-g-sns-sqs-cloudwatch-cloudformation/README.md)**

## Important Notes

- **Resource Cleanup**: Remember to delete AWS resources after testing to avoid unnecessary charges
- **Region Consistency**: Ensure all resources are created in the same AWS region (default: us-east-1)
- **IAM Permissions**: Verify your AWS user has appropriate permissions for each service
- **Cost Awareness**: Some AWS services may incur charges; monitor your AWS billing dashboard
- **Profile Name**: Use the AWS CLI profile `s3974735-cloud-operations` as configured in the scripts

## Technologies Used

- **AWS Services**: S3, EC2, Route 53, CloudWatch, SNS, SQS, CloudFormation, Elastic Beanstalk, RDS, VPC, IAM
- **Scripting**: Bash shell scripts
- **Infrastructure as Code**: CloudFormation (YAML)
- **Application**: PHP dynamic website
- **Tools**: AWS CLI

## License

This project is for educational purposes as part of AWS cloud operations coursework.

## References

- [AWS Documentation](https://docs.aws.amazon.com/)
- [AWS CLI Command Reference](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/index.html)
- [CloudFormation Documentation](https://docs.aws.amazon.com/cloudformation/)
