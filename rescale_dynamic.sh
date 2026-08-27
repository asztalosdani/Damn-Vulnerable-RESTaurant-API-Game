#!/usr/bin/env bash

set -euo pipefail

# host.docker.internal is required to reach the application running on the host.
# The host-gateway mapping provides that name on Linux Docker installations.
docker run --rm \
    --add-host=host.docker.internal:host-gateway \
    -v "$(pwd)/em.yaml:/app/em.yaml" \
    -v "$(pwd)/output:/output" \
    -e SSCG_UID="PASTE_SSCG_UID_HERE" \
    -e AUTH_HEADER="bearer myToken" \
    -e SUT_URL="http://host.docker.internal:8091/openapi.json" \
    -e MAX_TIME="10s" \
    --pull=always \
    harbor.rescale-project.eu/rescale-all/brute

docker run \
    -v "$(pwd)/output:/output" \
    -e SSCG_UID="PASTE_SSCG_UID_HERE" \
    -e CERT_FILE="/cert/certificate.p12" -v "$(pwd)/certificate.p12:/cert/certificate.p12" \
    -e CERT_PASS=12345678 \
    -e AUTH_TOKEN="PASTE_AUTH_TOKEN_HERE" \
    --pull=always \
    harbor.rescale-project.eu/rescale-all/dscg_generator --tools-list "brute"
