#!/bin/bash
set -eux

sudo ctr -n k8s.io images pull registry.local.dev:80/fastapp:v1 --plain-http