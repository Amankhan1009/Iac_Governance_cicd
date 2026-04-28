#!/bin/bash

cd terraform/env/dev || exit

terraform plan -detailed-exitcode

EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "PASS: No drift detected"
elif [ $EXIT_CODE -eq 2 ]; then
  echo "FAIL: Drift detected or changes pending"
else
  echo "ERROR: Terraform plan failed"
fi
