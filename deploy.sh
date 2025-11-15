#!/bin/bash
set -e

echo "=== Deploy Instancia 2 ==="

# Cargar .env
if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

# Detectar IP si no existe
if [ -z "${PUBLIC_IP}" ]; then
  PUBLIC_IP=$(curl -s https://ifconfig.me || true)
  export PUBLIC_IP
fi

echo "Usando IP pública: ${PUBLIC_IP}"

# Crear carpetas necesarias
mkdir -p grafana/provisioning/dashboards
mkdir -p grafana/provisioning/datasources
mkdir -p prometheus
mkdir -p fail2ban

# Bajar contenedores previos
docker compose down -v --remove-orphans || true

# Levantar servicios
docker compose up -d --build

echo "=== Despliegue completado ==="
