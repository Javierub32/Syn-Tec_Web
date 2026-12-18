#!/bin/sh
set -eu

application_id=${1:?Pass the Dokploy application ID}
case "$application_id" in
    *[!A-Za-z0-9_-]*) echo "Invalid Dokploy application ID" >&2; exit 1 ;;
esac

IFS= read -r token
if [ -z "$token" ]; then
    echo "Missing Dokploy API token" >&2
    exit 1
fi

printf 'x-api-key: %s\n' "$token" |
    curl --noproxy '*' --fail-with-body --silent --show-error \
        --connect-timeout 5 --max-time 30 \
        --request POST --header @- --header 'Content-Type: application/json' \
        --data "{\"applicationId\":\"$application_id\"}" \
        http://127.0.0.1:3000/api/application.deploy
