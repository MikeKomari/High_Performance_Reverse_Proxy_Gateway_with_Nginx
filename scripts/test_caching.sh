#!/usr/bin/env bash

# Get a token first:
#   export TOKEN=$(curl -s -X POST http://localhost:8080/api/v1/auth/login \
#     -H "Content-Type: application/json" -d '{"usn":"<user>","pass":"<password>"}' | jq -r .token)
: "${TOKEN:?Set TOKEN first (see the comment at the top of this script)}"

echo "First request (expected: MISS)"
curl -i -H "Authorization: Bearer ${TOKEN}" http://localhost:8080/api/v1/data/items

echo ""
echo "------------------------------"

echo "Second request immediately (expected: HIT)"
curl -i -H "Authorization: Bearer ${TOKEN}" http://localhost:8080/api/v1/data/items
echo ""
echo "------------------------------"

echo "Third request immediately (expected: HIT)"
curl -i -H "Authorization: Bearer ${TOKEN}" http://localhost:8080/api/v1/data/items
echo ""
echo "------------------------------"

echo "Sleeping 2 seconds to expire microcache..."
sleep 2

echo "Fourth request after expiration (expected: MISS)"
curl -i -H "Authorization: Bearer ${TOKEN}" http://localhost:8080/api/v1/data/items
echo ""
echo "------------------------------"
