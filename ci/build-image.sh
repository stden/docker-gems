#!/bin/bash
# Build one image with a fresh base image and no cache.
# Usage: IMAGE=java ci/build-image.sh
# If GITHUB_TOKEN is set, the build gets it as the github_auth_header secret.
# The code-quality image sends it with its GitHub API requests.
set -euo pipefail

secret=()
if [ -n "${GITHUB_TOKEN:-}" ]; then
  export GITHUB_AUTH_HEADER="Authorization: Bearer $GITHUB_TOKEN"
  secret=(--secret "id=github_auth_header,env=GITHUB_AUTH_HEADER")
fi

ci/heading.sh build "BUILD: ${IMAGE:?}"
docker build --progress=plain --pull --no-cache "${secret[@]}" --tag "$IMAGE:latest" "$IMAGE"
ci/heading.sh pass "BUILD PASSED: $IMAGE"
