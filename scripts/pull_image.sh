#!/bin/bash
set -eux

REGISTRY="registry.local.dev:80"

if ! grep -q "$REGISTRY" /etc/hosts; then
    echo "192.168.10.150 registry.local.dev" | sudo tee -a /etc/hosts
fi

sudo ctr -n k8s.io images pull registry.local.dev:80/fastapp:v1 --plain-http