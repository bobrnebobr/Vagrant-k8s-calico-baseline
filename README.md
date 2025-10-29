# 1. Описание решения


# 2. Запуск решения

```bash
mkdir -p inner_scripts
vagrant up
```

Ждем, пока ВМ загрузятся. Потом прокидываем в локальный регистр наше docker Image. Приложение внутри должно работать на порте 8000

Необходимо через nano прокинуть в /etc/hosts следующую строку:
```
192.168.10.150 registry.local.dev
```
После этого в настройках докера прописать 
```
"insecure-registries": [
    "registry.local.dev:80"
  ]
```

После этого можно делать следующее:
```bash
docker tag fastapp:v1 registry.local.dev:80/fastapp:v1
docker push registry.local.dev:80/fastapp:v1
vagrant provision --provision-with pull_image
```

Прописав в /etc/hosts следующую строку, сможем на хост-машине получить доступ через fastapp.local.dev
```
192.168.10.100 fastapp.local.dev 
```