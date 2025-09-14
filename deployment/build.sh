#!/bin/bash
set -e

echo "==> Building Lambda packages..."
cd lambda-code
for f in *.py; do
  zip "${f%.py}.zip" "$f"
done
cd ..
