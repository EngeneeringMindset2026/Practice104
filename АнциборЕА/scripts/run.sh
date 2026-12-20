#!/bin/bash

set -e

docker rm -f my-nginx-v1 my-nginx-v2 2>/dev/null || true

docker run -d --name my-nginx-v1 -p 8081:80 my-nginx:1.0
docker run -d --name my-nginx-v2 -p 8082:80 my-nginx:2.0

echo "Version 1.0: http://localhost:8081"
echo "Version 2.0: http://localhost:8082"
