#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
aws s3 cp s3://cosc2825-s3974735.site /var/www/html --recursive
