#!/bin/sh
set -eu

aws s3 mb s3://test-bucket
echo "List S3 buckets"
aws s3 ls

# https://github.com/floci-io/floci/issues/2267
aws sqs create-queue --endpoint-url http://localhost:4566 --queue-name testqueue
