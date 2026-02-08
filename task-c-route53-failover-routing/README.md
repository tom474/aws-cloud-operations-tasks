# Task C: Route 53 Failover Routing

## Files

- `configure-failover-routing.sh` - Create hosted zone and configure failover routing
- `configure-healthcheck-and-notification.sh` - Set up health check and CloudWatch alarms with SNS notifications
- `upsert-failover-routing.sh` - Update failover routing with new health check
- `failover-primary.json` - Primary failover record configuration
- `failover-secondary.json` - Secondary failover record configuration
- `health-check.json` - Initial health check configuration
- `updated-health-check.json` - Updated health check configuration
- `upsert-failover-primary.json` - Updated primary failover record configuration
- `healthcheck-alarm.json` - CloudWatch alarm configuration

## Prerequisites

- AWS CLI installed and configured
- AWS profile: `s3974735-cloud-operations`
- Student ID: s3974735
- Domain: `cosc2825-s3974735.site`
- EC2 instances for primary and secondary endpoints

## Steps

### 1. Configure Failover Routing

```bash
./configure-failover-routing.sh
```

Creates Route 53 hosted zone and configures primary and secondary failover record sets.

### 2. Configure Health Check and Notification

```bash
./configure-healthcheck-and-notification.sh
```

Creates SNS topic for notifications, sets up Route 53 health check, and configures CloudWatch alarm to monitor endpoint health.

### 3. Upsert Failover Routing

```bash
./upsert-failover-routing.sh
```

Starts EC2 instance, creates updated health check, and updates primary failover record set.

## Clean Up

To delete resources:

```bash
# Delete Route 53 records
aws route53 change-resource-record-sets \
  --hosted-zone-id <hosted-zone-id> \
  --change-batch '{"Changes":[{"Action":"DELETE","ResourceRecordSet":{...}}]}' \
  --profile s3974735-cloud-operations

# Delete health checks
aws route53 delete-health-check --health-check-id <health-check-id> --profile s3974735-cloud-operations

# Delete CloudWatch alarm
aws cloudwatch delete-alarms --alarm-names s3974735-taskc-healthcheck-alarm --profile s3974735-cloud-operations

# Delete SNS topic
aws sns delete-topic --topic-arn <sns-topic-arn> --profile s3974735-cloud-operations

# Delete hosted zone
aws route53 delete-hosted-zone --id <hosted-zone-id> --profile s3974735-cloud-operations
```
