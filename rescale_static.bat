
@REM static analysis
docker run ^
    -e SBOM_IN="/app/sbom.json" -v .\sbom.json:/app/sbom.json ^
    -e SRC_PATH="/app/src/" -v .:/app/src -v /app/src/.venv -v /app/src/out ^
    -e LANG_INFO="Python" ^
    -e CERT_FILE="/cert/certificate.p12" -v ./certificate.p12:/cert/certificate.p12 ^
    -e CERT_PASS=12345678 ^
    -e AUTH_TOKEN="PASTE_AUTH_TOKEN_HERE" ^
    -v .\out:/app/out ^
    harbor.rescale-project.eu/rescale-all/static_analysis_module
