#!/usr/bin/env bash

# Get a token first:
#   export TOKEN=$(curl -s -X POST http://localhost:8080/api/v1/auth/login \
#     -H "Content-Type: application/json" -d '{"usn":"<user>","pass":"<password>"}' | jq -r .token)
: "${TOKEN:?Set TOKEN first (see the comment at the top of this script)}"

ab -n 100 -c 20 \
  -H "Authorization: Bearer ${TOKEN}" \
  -H "Content-Type: application/json" \
  http://localhost:8080/api/v1/data/items