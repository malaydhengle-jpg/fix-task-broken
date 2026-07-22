#!/bin/bash
set -e
pytest /tests/test_outputs.py --json-report --json-report-file=/tests/ctrf.json
if [ $? -eq 0 ]; then
 echo 1 > /app/reward.txt
else
 echo 0 > /app/reward.txt
fi
