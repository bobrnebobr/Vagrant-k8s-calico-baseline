#!/bin/bash
set -eux

WORKER_IP=$1
echo "KUBELET_EXTRA_ARGS=--node-ip=$WORKER_IP" | sudo tee /etc/default/kubelet

sudo systemctl daemon-reload
sudo systemctl restart kubelet

bash /vagrant/scripts/joincluster.sh