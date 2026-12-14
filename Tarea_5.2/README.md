# Tarea 5.2: Despliegue de entorno virtualizado y gestión de redes virtuales

## Entorno implementado
Despliegue híbrido sobre equipo anfitrión **Windows 11** utilizando dos hipervisores Tipo 2 (**Oracle VirtualBox 7.2.22** y **VMware Workstation**) con servidores **Ubuntu Server 26.04.1 LTS** (2 vCPU, 2048 MB RAM y discos dinámicos con aprovisionamiento fino).

## Direccionamiento y redes virtuales
| Máquina Virtual | Hipervisor | Interfaz | Modo de Red | Dirección IP |
| :--- | :--- | :--- | :--- | :--- |
| Ubuntu-VBox | VirtualBox | enp0s3 | NAT | 10.0.2.15/24 |
| Ubuntu-VBox | VirtualBox | enp0s8 | Host-Only | 192.168.56.101/24 |
| Ubuntu-VMware | VMware | ens33 | Bridged (VMnet0) | 192.168.1.50/24 |
| Ubuntu-VMware | VMware | ens34 | Host-Only (VMnet1) | 192.168.50.128/24 |

## Recursos compartidos
* **Almacenamiento:** Aprovisionamiento fino (`.vdi` de 25 GB en VirtualBox y `.vmdk` de 20 GB en VMware).
* **Carpeta compartida:** `C:\CompartidaVBox` (Windows 11) montada en `/mnt/compartida` (`Ubuntu-VBox`), validada con el archivo `prueba.txt`.

## Archivos incluidos
* `99-hostonly.yaml`: Configuración estática de red en Netplan para modo Bridged.
* `aprovisionamiento.sh`: Script bash para auditar interfaces, rutas, conectividad ICMP y servicio SSH.
