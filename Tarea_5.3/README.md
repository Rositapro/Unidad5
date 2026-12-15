# Tarea 5.3: Proyecto integrador de virtualización de servicios y migración de infraestructura

## Arquitectura implementada
* **Anfitrión:** Windows 11 (`192.168.56.1` en red Host-Only).
* **Hipervisor:** Oracle VirtualBox 7.2.22.
* **Máquina virtual:** `Ubuntu-VBox` (Ubuntu Server 26.04.1 LTS, 2 vCPU, 2048 MB RAM, disco dinámico `.vdi` de 25 GB).
* **Interfaces:** `enp0s3` (NAT `10.0.2.15/24`) y `enp0s8` (Host-Only `192.168.56.101/24`).
* **Appliance exportado:** `Ubuntu-VBox.ova` (3.30 GB).

## Inventario de servicios
| Servicio | Tecnología | Puerto(s) | Configuración clave |
| :--- | :--- | :--- | :--- |
| DNS | BIND9 | 53 TCP/UDP | Zona maestra `empresa.local` (`www`, `ns1`, `bd`) |
| DHCP | isc-dhcp-server | 67 UDP | Rango `192.168.56.150` - `192.168.56.200` en `enp0s8` |
| Web HTTPS | Apache2 + OpenSSL | 80, 443 TCP | Sitio SSL activo en `https://192.168.56.101` |
| Base de datos | PostgreSQL | 5432 TCP | Base `proyecto_final`, tabla `servicios`, usuario `rosalinda` |
| Almacenamiento | VBox Shared Folder / SFTP | 22 TCP | `/mnt/compartida` sincronizada con `C:\CompartidaVBox` |

## Manual de reconstrucción paso a paso

### Opción A: Replicación desde el appliance OVA
* Abrir Oracle VirtualBox y seleccionar **Archivo > Importar servicio virtualizado**.
* Elegir `Ubuntu-VBox.ova`, confirmar recursos y finalizar la importación.
* Iniciar la máquina virtual y montar la carpeta compartida si aplica: `sudo mount -t vboxsf CompartidaVBox /mnt/compartida`.

### Opción B: Reconstrucción desde código (IaC)
* Crear una máquina virtual Ubuntu Server en VirtualBox con Adaptador 1 en NAT y Adaptador 2 en Host-Only (`192.168.56.101`).
* Copiar los scripts del repositorio al servidor y otorgar permisos de ejecución:
  `chmod +x despliegue_servicios.sh verificacion.sh`
* Ejecutar el despliegue automatizado:
  `./despliegue_servicios.sh`
* Validar la operación integral de todos los servicios:
  `./verificacion.sh`

## Contingencia y restauración
Se creó la instantánea limpia `Estado_Estable_5.3` en VirtualBox. Posteriormente se simuló un fallo de sintaxis en `/etc/apache2/apache2.conf` provocando la caída de `apache2`, y se restauró `Estado_Estable_5.3` recuperando el servicio HTTPS y el resto de la infraestructura sin pérdida de datos.
