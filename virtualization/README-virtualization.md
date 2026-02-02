# Dokumentasi Virtualisasi (Soal 2a)

Folder ini mendokumentasikan proses instalasi dan konfigurasi Virtual Machine (VM) Ubuntu Server menggunakan VirtualBox.

## Spesifikasi VM
- **Hypervisor:** VirtualBox
- **Guest OS:** Ubuntu Server
- **RAM:** 2048 MB or more
- **Storage:** 25 GB (Dynamically allocated)

## Langkah Instalasi

### 1. Pembuatan VM
1.  Buka VirtualBox -> "New"
2.  Nama: `ubuntu-server-uas-sistem-operasi`
3.  Type: Linux, Version: Ubuntu (64-bit)
4.  Konfigurasi min Resource: 2 CPU Cores, 2GB RAM

![Proses Instalasi VM](screenshots/vm-install.png)


### 2. Konfigurasi Jaringan (NAT)
Agar VM aman namun tetap bisa akses internet:
- **Adapter 1:** Attached to NAT
- **Port Forwarding:**
    - Host Port: `2222` -> Guest Port: `22` (SSH Access)

![Konfigurasi Network NAT](screenshots/network-config.png)


### 3. Shared Folder
Untuk pertukaran file antara Host (Windows) dan Guest (Ubuntu):
1.  Settings -> Shared Folders
2.  Add Folder Path: `C:\shr` (sesuaikan)
3.  Set mount point: `/media/shr`
4.  Centang: **Auto-mount** & **Make Permanent**

![Konfigurasi Shared Folder](screenshots/shared-folder.png)