#!/bin/bash
#####################################
# Author: Vignesh
# created_date: 12-03-2026
# This Script will fetch the AWS resources
# version v1

set -x # debug mode
set -e # break on error
set -o # pipefail

# AWS S3
echo " list the AWS S3 buckets"
aws s3 ls

#AWS EC2
echo "list the AWS EC2"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId

# AWS lambda
 echo " list the lambda"
 aws lambda list-functions

# AWS IAM Users
 echo " list the IAM Users"
 aws iam list-users
