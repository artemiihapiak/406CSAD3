#!/usr/bin/env bash
set -euo pipefail

npm ci
npm run build
npm test

output_file=$(mktemp)
trap 'rm -f "$output_file"' EXIT
node build/hello.js > "$output_file"
printf 'Hello World\n' | cmp - "$output_file"
