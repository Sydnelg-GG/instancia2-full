#!/bin/bash
set -e

echo "=== Instalando Docker y Docker Compose en Ubuntu 22.04 ==="

# Actualizar repositorios
sudo apt update -y
sudo apt upgrade -y

# Instalar dependencias
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common gnupg lsb-release

# Agregar la llave GPG oficial de Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# Agregar repositorio de Docker
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Actualizar repositorios de nuevo
sudo apt update -y

# Instalar Docker
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Añadir usuario actual al grupo docker para no usar sudo
sudo usermod -aG docker $USER

echo "=== Docker instalado correctamente ==="
echo "Es recomendable cerrar sesión y volver a iniciar para aplicar permisos del grupo docker."
