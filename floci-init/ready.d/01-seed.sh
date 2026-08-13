#!/bin/sh
set -eu

aws s3 mb s3://test-bucket
echo "List S3 buckets"
aws s3 ls

aws sqs create-queue --queue-name testqueue
