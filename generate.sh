#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f spec/openapi.yaml ]]; then
  echo "Run this command from the rivergate-sdk-typescript repository root." >&2
  exit 2
fi

docker run --rm \
  -v "$PWD/spec/openapi.yaml:/input/openapi.yaml:ro" \
  -v "$PWD:/output" \
  openapitools/openapi-generator-cli:v7.28.0 generate \
  -i /input/openapi.yaml -g typescript-fetch -o /output \
  -c /output/openapi-generator-config.json \
  --global-property=apiTests=false,modelTests=false
