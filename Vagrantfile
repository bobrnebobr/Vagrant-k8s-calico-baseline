# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure(2) do |config|

  NodeCount = 2
  Provider = "vmware_desktop"

  config.vm.box = "bento/ubuntu-22.04"
  config.vm.provision "shell", path: "scripts/install_docker.sh", name: "install_docker"
  config.vm.provision "shell", path: "scripts/install_k8s.sh", name: "install_k8s"
  config.vm.provision "shell", path: "scripts/pull_image.sh", name: "pull_image", run: "never"

  config.vm.synced_folder ".", "/vagrant", disabled: true
  config.vm.synced_folder "./inner_scripts", "/vagrant/scripts"

  config.vm.define "master" do |master|
    master.vm.hostname = "master"
    master.vm.network "private_network", ip: "192.168.10.100"

    master.vm.provider Provider do |v|
      v.memory = 4096
      v.cpus = 4
      v.gui = true
      v.promiscuous = true
    end

    master.vm.provision "shell", path: "scripts/creating_cluster.sh", name: "create_cluster"
    master.vm.provision "shell", path: "scripts/install_helm.sh", name: "install_helm"
    master.vm.provision "shell", path: "scripts/deploy_calico.sh", name: "deploy_calico"
    master.vm.provision "shell", path: "scripts/install_ingress_nginx.sh", name: "install_ingress"
    master.vm.provision "shell", path: "scripts/install_metallb.sh", name: "install_metallb"
    master.vm.provision "shell", path: "scripts/create_docker_registry.sh", name: "create_docker_registry"
    master.vm.provision "shell", path: "scripts/deploy_app.sh", name: "deploy_app"

    master.vm.box_download_insecure = true
    master.vm.synced_folder "manifests", "/vagrant/manifests"
  end

  (1..NodeCount).each do |i|
    worker_ip = "192.168.10.#{i+1}"
    config.vm.define "worker#{i}" do |worker|
      worker.vm.hostname = "worker#{i}"
      worker.vm.network "private_network", ip: worker_ip
      worker.vm.provider Provider do |v|
        v.memory = 4096
        v.cpus = 2
        v.gui = true
      end
      worker.vm.provision "shell", path: "scripts/initial_worker.sh", args: [worker_ip], name: "initial_worker"
      worker.vm.box_download_insecure = true
    end
  end
end