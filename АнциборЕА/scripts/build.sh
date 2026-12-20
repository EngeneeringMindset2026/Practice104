#!/bin/bash

set -e

docker build --build-arg APP_VERSION=1.0 -t my-nginx:1.0 .
docker build --build-arg APP_VERSION=2.0 -t my-nginx:2.0 .

echo "Both Docker images have been built successfully."
