#!/bin/bash
# User Data Script for Task E - Dynamic Website EC2 Instances
# This script installs Apache, PHP, and deploys the website from S3

# Update system packages
dnf update -y

# Install Apache HTTP Server and PHP with MySQL support
dnf install -y httpd php php-mysqlnd php-json

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Download website files from S3
aws s3 cp s3://${S3_BUCKET}/dynamic-website/ /var/www/html/ --recursive --region ${AWS_REGION}

# Set proper ownership and permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Restart Apache to apply changes
systemctl restart httpd
