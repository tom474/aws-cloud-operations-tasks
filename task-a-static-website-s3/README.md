# Task A: Static Website with S3

## Files

- `create-s3-buckets.sh` - Create S3 buckets for website and backup
- `upload-files-and-enable-static-website-hosting.sh` - Upload files and configure static hosting
- `enable-bucket-versioning.sh` - Enable versioning on buckets
- `configure-bucket-lifecycle-rules.sh` - Configure lifecycle policies
- `configure-cross-region-backup.sh` - Set up cross-region replication
- `configure-email-notifications.sh` - Configure SNS email notifications
- `bucket-policy.json` - Bucket policy for public access
- `lifecycle-policy.json` - Lifecycle configuration
- `replication-config.json` - Replication configuration
- `sns-topic-policy.json` - SNS topic policy
- `static-website/` - Website files (HTML, CSS, JS)

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735

## Steps

### 1. Create S3 Buckets
```bash
./create-s3-buckets.sh
```
Creates main bucket `cosc2825-s3974735.site` (us-east-1) and backup bucket `cosc2825-s3974735-backup` (us-west-2).

### 2. Enable Versioning to Retain Deleted Files
```bash
./enable-bucket-versioning.sh
```
Enables versioning on both buckets for data protection.

### 3. Configure Lifecycle Rules for Deleted Files
```bash
./configure-bucket-lifecycle-rules.sh
```
Applies lifecycle policies to manage object storage classes and expiration.

### 4. Configure Email Notifications
```bash
./configure-email-notifications.sh
```
Creates SNS topic and configures S3 event notifications to email.

### 5. Configure Cross-Region Backup
```bash
./configure-cross-region-backup.sh
```
Sets up replication from main bucket to backup bucket for disaster recovery.

### 6. Upload Website Files and Enable Static Website Hosting
```bash
./upload-files-and-enable-static-website-hosting.sh
```
Uploads website files, configures static hosting, and sets bucket policy for public access.

## Clean Up

To delete resources:

```bash
# Empty and delete buckets
aws s3 rm s3://cosc2825-s3974735.site --recursive --profile s3974735-cloud-operations
aws s3 rb s3://cosc2825-s3974735.site --profile s3974735-cloud-operations

aws s3 rm s3://cosc2825-s3974735-backup --recursive --profile s3974735-cloud-operations
aws s3 rb s3://cosc2825-s3974735-backup --profile s3974735-cloud-operations

# Delete SNS topic
aws sns delete-topic --topic-arn arn:aws:sns:us-east-1:748776560001:s3974735-s3-notifications --profile s3974735-cloud-operations
```
