#!/bin/bash
set -e

echo "==> Deploying CloudFormation stacks..."

# 1. Deploy base infra
aws cloudformation deploy \
  --template-file infra/infra.yaml \
  --stack-name etl-infra \
  --capabilities CAPABILITY_NAMED_IAM

# 2. Deploy Lambdas
aws cloudformation deploy \
  --template-file infra/lambdas.yaml \
  --stack-name etl-lambdas \
  --capabilities CAPABILITY_NAMED_IAM

# 3. Deploy Step Functions
aws cloudformation deploy \
  --template-file infra/stepfunctions.yaml \
  --stack-name etl-stepfunctions \
  --capabilities CAPABILITY_NAMED_IAM
