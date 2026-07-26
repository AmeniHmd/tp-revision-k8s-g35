#!/usr/bin/env bash
# Construit et pousse les trois images de l'application.
#   REGISTRY=registry.efi-academy.com/tp-revision ./scripts/build-and-push.sh
set -euo pipefail

REGISTRY="${REGISTRY:-registry.efi-academy.com/tp-revision}"
TAG="${TAG:-1.0.0}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

for svc in frontend backend-write backend-read; do
  echo "== build ${REGISTRY}/${svc}:${TAG}"
  docker build -t "${REGISTRY}/${svc}:${TAG}" "${ROOT}/apps/${svc}"
  docker push "${REGISTRY}/${svc}:${TAG}"
done

echo "== images disponibles :"
for svc in frontend backend-write backend-read; do
  echo "   ${REGISTRY}/${svc}:${TAG}"
done
