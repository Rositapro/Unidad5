#!/bin/bash
set -e

sudo apt update && sudo apt install -y bind9 isc-dhcp-server apache2 openssl postgresql ufw

# DNS (bind9) - Zona empresa.local
sudo tee /etc/bind/named.conf.local <<EOF
zone "empresa.local" {
    type master;
    file "/etc/bind/db.empresa.local";
};
EOF

sudo tee /etc/bind/db.empresa.local <<EOF
\$TTL 604800
@ IN SOA ns1.empresa.local. admin.empresa.local. (2 604800 86400 2419200 604800)
@ IN NS ns1.empresa.local.
ns1 IN A 192.168.56.101
www IN A 192.168.56.101
bd  IN A 192.168.56.101
EOF
sudo systemctl restart bind9

# DHCP (isc-dhcp-server) en enp0s8
sudo sed -i 's/^INTERFACESv4=.*/INTERFACESv4="enp0s8"/' /etc/default/isc-dhcp-server
sudo tee -a /etc/dhcp/dhcpd.conf <<EOF
subnet 192.168.56.0 netmask 255.255.255.0 {
  range 192.168.56.150 192.168.56.200;
  option routers 192.168.56.1;
  option domain-name-servers 192.168.56.101;
}
EOF
sudo systemctl restart isc-dhcp-server

# Web HTTPS (Apache + SSL)
sudo tee /var/www/html/index.html <<EOF
<h1>Servidor Integrador - Tarea 5.3</h1>
<p>Alumna: Rosalinda Cedillo Osornio | HTTPS Activo</p>
EOF
sudo a2enmod ssl
sudo a2ensite default-ssl
sudo systemctl restart apache2

# Base de datos (PostgreSQL)
sudo -u postgres psql -c "CREATE USER rosalinda WITH PASSWORD 'admin123';"
sudo -u postgres psql -c "CREATE DATABASE proyecto_final OWNER rosalinda;"
sudo -u postgres psql -d proyecto_final -c "CREATE TABLE servicios (id serial PRIMARY KEY, nombre varchar(50), estado varchar(20)); INSERT INTO servicios (nombre, estado) VALUES ('dns','activo'),('dhcp','activo'),('web_https','activo'),('postgresql','activo'),('almacenamiento','activo');"

# Firewall UFW
sudo ufw allow 22/tcp
sudo ufw allow 53
sudo ufw allow 67/udp
sudo ufw allow 80,443/tcp
sudo ufw allow 5432/tcp
sudo ufw --force enable
