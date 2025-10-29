#!/bin/bash
set -eux

kubectl apply -f /vagrant/manifests/deployment.yaml
kubectl apply -f /vagrant/manifests/service.yaml
kubectl apply -f /vagrant/manifests/hpa.yaml
kubectl apply -f /vagrant/manifests/app-ingress.yaml
