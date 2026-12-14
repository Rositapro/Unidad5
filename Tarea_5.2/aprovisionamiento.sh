#!/bin/bash
echo "=== Interfaces de Red Activas ==="
ip -4 a

echo "=== Tabla de Rutas ==="
ip route

echo "=== Prueba de Salida a Internet ==="
ping -c 4 8.8.8.8

echo "=== Estado del Servicio SSH ==="
systemctl is-active ssh

echo "=== Verificacion de Carpeta Compartida (VirtualBox) ==="
if [ -d "/mnt/compartida" ]; then
    ls -l /mnt/compartida
fi
