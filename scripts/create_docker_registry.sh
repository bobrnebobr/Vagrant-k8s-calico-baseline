#!/bin/bash
set -eux

helm repo add twuni https://twuni.github.io/docker-registry.helm
helm repo update

kubectl create namespace docker-registry

helm install http-registry twuni/docker-registry \
  --namespace docker-registry \
  --set ingress.enabled=false \
  --set service.type=ClusterIP \
  --set service.port=80

kubectl apply -f /vagrant/manifests/docker-registry-ingress.yaml
