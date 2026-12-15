#!/bin/bash

set -e

USERNAME=$1
IMAGE_NAME=$2
TAG=$3
BUILD_PATH=$4
IMAGE="$USERNAME/$IMAGE_NAME:$TAG"

docker build -t "$IMAGE" "$BUILD_PATH"
docker push "$IMAGE"

echo "Image publiée avec succès : $IMAGE"
