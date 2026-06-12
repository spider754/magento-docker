#!/bin/bash

sudo apt update && sudo apt upgrade -y

sudo apt install docker.io
sudo apt install docker-compose-v2

sudo usermod -aG docker $USER

newgrp docker

source .env

echo "$DOCKER_PASSWORD" | docker login -u "$DOCKER_USERNAME" --password-stdin

mkdir ~/project/magento
mkdir ./magento/php
mkdir ./magento/src
mkdir ./magento/nginx

mv Dockerfile ./magento/php/Dockerfile
mv default.conf ./magento/nginx/default.conf
