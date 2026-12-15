#!/bin/bash
echo "=== Estado de servicios ==="
systemctl is-active bind9 isc-dhcp-server apache2 postgresql ssh

echo "=== Reglas de Firewall ==="
sudo ufw status

echo "=== Prueba DNS ==="
dig @192.168.56.101 www.empresa.local +short

echo "=== Prueba PostgreSQL ==="
sudo -u postgres psql -d proyecto_final -c "SELECT * FROM servicios;"

echo "=== Almacenamiento compartido ==="
ls -l /mnt/compartida

echo "=== Desempeno del servidor ==="
free -h && uptime && df -h /
