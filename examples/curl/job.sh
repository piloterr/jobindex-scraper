#!/usr/bin/env bash
# Jobindex Job API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./job.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/jobindex/job" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=h1729271
