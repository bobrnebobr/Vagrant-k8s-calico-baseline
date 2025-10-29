#!/bin/bash
set -eux

echo "=== Установка MetalLB ==="

helm repo add metallb https://metallb.github.io/metallb
helm install metallb metallb/metallb --namespace metallb-system --create-namespace

kubectl wait --for=condition=Ready pod \
  -l app.kubernetes.io/component=controller \
  -n metallb-system \
  --timeout=180s

kubectl rollout status daemonset/metallb-speaker -n metallb-system --timeout=180s

kubectl apply -f /vagrant/manifests/metallb_config.yaml