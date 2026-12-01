#!/usr/bin/env bash
# PyPI Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~pypi-packages"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Popular pytest plugins (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "pytest"
    ],
    "minDownloads": 100000,
    "maxResults": 100
  }'

# 2. Exact packages (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "packageNames": [
      "fastapi",
      "flask",
      "django"
    ]
  }'

# 3. Newest packages on PyPI (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "listType": "new",
    "maxResults": 40
  }'
