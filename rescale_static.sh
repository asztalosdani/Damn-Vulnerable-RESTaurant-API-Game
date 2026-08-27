#!/usr/bin/env bash

set -euo pipefail

# Static analysis
docker run \
    -e SBOM_IN="/app/sbom.json" -v "$(pwd)/sbom.json:/app/sbom.json" \
    -e SRC_PATH="/app/src/" -v "$(pwd):/app/src" -v /app/src/.venv \
    -e LANG_INFO="Python" \
    -e CERT_FILE="/cert/certificate.p12" -v "$(pwd)/certificate.p12:/cert/certificate.p12" \
    -e CERT_PASS=12345678 \
    -e AUTH_TOKEN="PASTE_AUTH_TOKEN_HERE" \
    -v "$(pwd)/out:/app/out" \
    harbor.rescale-project.eu/rescale-all/static_analysis_module
