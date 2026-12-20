#!/bin/bash

set -e

DOCKERHUB_USER="${DOCKERHUB_USER:-elenamazurka}"

docker tag my-nginx:1.0 "$DOCKERHUB_USER/my-nginx:1.0"
docker tag my-nginx:2.0 "$DOCKERHUB_USER/my-nginx:2.0"

docker push "$DOCKERHUB_USER/my-nginx:1.0"
docker push "$DOCKERHUB_USER/my-nginx:2.0"

echo "Both images have been published successfully."
