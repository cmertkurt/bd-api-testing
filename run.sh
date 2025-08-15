#!/bin/sh
set -eu

echo "=== Hoppscotch CLI debug ==="
echo "HOPP_COLLECTION_ID=$HOPP_COLLECTION_ID"
echo "HOPP_ENV_ID=$HOPP_ENV_ID"
echo "HOPP_SERVER=${HOPP_SERVER:-<cloud>}"
echo "============================"

mkdir -p /work/reports

if [ -n "${HOPP_SERVER:-}" ]; then
  echo "Running Hoppscotch tests on: $HOPP_SERVER"
  hopp test "$HOPP_COLLECTION_ID" \
    --env "$HOPP_ENV_ID" \
    --token "$HOPP_TOKEN" \
    --server "$HOPP_SERVER" \
    --reporter-junit /work/reports/hopp.xml
else
  echo "Running Hoppscotch tests on Hoppscotch Cloud"
  hopp test "$HOPP_COLLECTION_ID" \
    --env "$HOPP_ENV_ID" \
    --token "$HOPP_TOKEN" \
    --reporter-junit /work/reports/hopp.xml
fi

EXIT_CODE=$?
echo "=== CLI exit code: $EXIT_CODE ==="
ls -l /work/reports || true
