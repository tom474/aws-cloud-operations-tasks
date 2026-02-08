# Task F: Dynamic Website with Elastic Beanstalk

## Files

- `create-elastic-beanstalk.sh` - Create Elastic Beanstalk application and upload application bundle
- `deploy-elastic-beanstalk.sh` - Deploy application to Elastic Beanstalk environment
- `retrieve-infrastructure-information.sh` - Retrieve infrastructure information from Task E CloudFormation stack
- `option-settings.json` - Configuration settings for Elastic Beanstalk environment
- `app-source/` - PHP application source files (CRUD application)

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- Region: us-east-1
- Task E CloudFormation stack deployed (for infrastructure information)
- S3 bucket: `cosc2825-s3974735-dynamic-website`
- Application bundle: `app-bundle.zip` (created from app-source/)

## Steps

### 1. Retrieve Infrastructure Information

```bash
./retrieve-infrastructure-information.sh
```

Retrieves VPC, subnet, security group, and RDS endpoint information from the Task E CloudFormation stack.

### 2. Create Elastic Beanstalk Application

```bash
./create-elastic-beanstalk.sh
```

Creates Elastic Beanstalk application "TaskF-TaskManager", uploads application bundle to S3, and creates application version.

### 3. Deploy Elastic Beanstalk Environment

```bash
./deploy-elastic-beanstalk.sh
```

Creates Elastic Beanstalk environment "TaskF-Production" with PHP 8.5 platform and deploys the application.

### 4. Access Website

After environment is ready, access the website using the CNAME from the deployment output:

```
http://<environment-cname>
```

## Clean Up

To delete resources:

```bash
# Terminate Elastic Beanstalk environment
aws elasticbeanstalk terminate-environment \
  --environment-name TaskF-Production \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Wait for environment termination
aws elasticbeanstalk wait environment-terminated \
  --environment-name TaskF-Production \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Delete application version
aws elasticbeanstalk delete-application-version \
  --application-name TaskF-TaskManager \
  --version-label v1 \
  --delete-source-bundle \
  --region us-east-1 \
  --profile s3974735-cloud-operations

# Delete Elastic Beanstalk application
aws elasticbeanstalk delete-application \
  --application-name TaskF-TaskManager \
  --region us-east-1 \
  --profile s3974735-cloud-operations
```
