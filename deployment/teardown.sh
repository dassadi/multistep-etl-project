#!/bin/bash
set -e

echo "==> Deleting stacks..."
aws cloudformation delete-stack --stack-name etl-stepfunctions
aws cloudformation delete-stack --stack-name etl-lambdas
aws cloudformation delete-stack --stack-name etl-infra
