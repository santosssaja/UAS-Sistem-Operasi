# Dokumentasi Containerization (Soal 2b)

Folder ini berisi implementasi containerization menggunakan Docker untuk aplikasi web sederhana (Nginx + MySQL).

### Setup Environment (Ubuntu Server)

Anda dapat memilih menggunakan **Cara Otomatis (Script)** atau **Cara Manual**.

#### A. Cara Otomatis (Recommended)
Jalankan script `auto-install-docker-container.sh` yang telah disediakan:

```bash
# 1. Berikan hak akses eksekusi
chmod +x auto-install-docker-container.sh

# 2. Jalankan script
./auto-install-docker-container.sh

# 3. NOTE: Setelah selesai, silakan Logout dan Login kembali agar permission user aktif.
```

#### B. Cara Manual
Jika ingin menjalankan langkah per langkah:

1. **Update Repository & Install Dependencies**
   ```bash
   sudo apt update
   sudo apt install apt-transport-https ca-certificates curl software-properties-common
   ```

2. **Install Docker Engine**
   ```bash
   curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
   sudo apt update
   sudo apt install docker-ce docker-ce-cli containerd.io
   ```

3. **Install Docker Compose**
   ```bash
   sudo apt install docker-compose-plugin
   ```

4. **Verifikasi Instalasi**
   ```bash
   sudo docker --version
   sudo docker compose version
   ```

5. **(Opsional) Menjalankan Docker Tanpa Sudo**
   ```bash
   sudo usermod -aG docker ${USER}
   su - ${USER}
   ```

### Langkah Menjalankan Docker

```bash
# 1. Build dan jalankan semua service
docker-compose up -d --build

# 2. Cek status container
docker ps

# Output yang diharapkan:
# CONTAINER ID   IMAGE        COMMAND                  STATUS          PORTS
# abc123...      uas-web      "nginx -g 'daemon of…"   Up 30 seconds   0.0.0.0:8080->80/tcp
# def456...      mysql:8.0    "docker-entrypoint.s…"   Up 30 seconds   0.0.0.0:3306->3306/tcp

# 3. Akses aplikasi di browser
# http://localhost:8080

# 4. Cek logs jika ada masalah
docker-compose logs -f

# 5. Stop semua container
docker-compose down

# 6. Stop dan hapus volume (reset database)
docker-compose down -v
```
