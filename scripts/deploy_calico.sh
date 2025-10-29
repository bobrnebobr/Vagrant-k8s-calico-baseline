#!/bin/bash
set -eux

cat > values.yaml <<EOF
installation:
  cni:
    type: Calico

calicoNetwork:
  bgp: Disabled
  ipPools:
  - cidr: 10.244.0.0/16
    encapsulation: None   # L2 без туннеля
EOF

helm repo add projectcalico https://docs.tigera.io/calico/charts
kubectl create namespace tigera-operator
helm install calico projectcalico/tigera-operator --version v3.31.0 -f values.yaml --namespace tigera-operator
