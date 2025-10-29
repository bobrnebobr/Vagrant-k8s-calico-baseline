#!/bin/bash
set -eux

MASTER_IP="192.168.10.100"
POD_CIDR="10.244.0.0/16"

echo "=== Настройка Kubelet Master c правильным IP: $MASTER_IP ==="
echo "KUBELET_EXTRA_ARGS=--node-ip=$MASTER_IP" | sudo tee /etc/default/kubelet

sudo systemctl daemon-reload
sudo systemctl restart kubelet

echo "=== Инициализация Kubernetes Master ==="

sudo kubeadm init \
  --apiserver-advertise-address=$MASTER_IP \
  --pod-network-cidr=$POD_CIDR \
  --ignore-preflight-errors=all

echo "=== Настройка Kubeconfig ==="

sudo mkdir -p /home/vagrant/.kube
sudo cp /etc/kubernetes/admin.conf /home/vagrant/.kube/config
sudo chown vagrant:vagrant /home/vagrant/.kube/config

sudo mkdir -p /root/.kube
sudo cp /etc/kubernetes/admin.conf /root/.kube/config

echo "=== Сохранение команды для присоединения Worker-нод ==="
sudo kubeadm token create --print-join-command > /vagrant/scripts/joincluster.sh

echo "=== Удаляем Taint с Master-ноды ==="
kubectl taint nodes master node-role.kubernetes.io/control-plane:NoSchedule-
