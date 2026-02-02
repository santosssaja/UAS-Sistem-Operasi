#!/bin/bash
set -e

# Warna untuk output text
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}[INFO] Memulai proses instalasi Docker...${NC}"

# 1. Update Repository
echo -e "${BLUE}[INFO] Step 1: Update repository dan install dependencies...${NC}"
sudo apt update
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

# 2. Add Docker GPG Key
echo -e "${BLUE}[INFO] Step 2: Menambahkan Docker GPG Key...${NC}"
if [ -f /usr/share/keyrings/docker-archive-keyring.gpg ]; then
    sudo rm /usr/share/keyrings/docker-archive-keyring.gpg
fi
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

# 3. Add Docker Repository
echo -e "${BLUE}[INFO] Step 3: Menambahkan repository Docker...${NC}"
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# 4. Install Docker Engine
echo -e "${BLUE}[INFO] Step 4: Install Docker Engine...${NC}"
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

# 5. Install Docker Compose Plugin
echo -e "${BLUE}[INFO] Step 5: Install Docker Compose Plugin...${NC}"
sudo apt install -y docker-compose-plugin

# 6. User Permission Configuration
echo -e "${BLUE}[INFO] Step 6: Konfigurasi user permission...${NC}"
if getent group docker > /dev/null 2>&1; then
    sudo usermod -aG docker ${USER}
    echo -e "${GREEN}[SUCCESS] User ${USER} telah ditambahkan ke group docker.${NC}"
else
    echo -e "${RED}[ERROR] Group docker tidak ditemukan.${NC}"
fi

# Verifikasi
echo -e "${BLUE}[INFO] Melakukan verifikasi instalasi...${NC}"
docker_version=$(sudo docker --version)
compose_version=$(sudo docker compose version)

echo -e "${GREEN}=========================================${NC}"
echo -e "${GREEN}   INSTALASI DOCKER BERHASIL SELESAI   ${NC}"
echo -e "${GREEN}=========================================${NC}"
echo -e "Docker Version  : ${docker_version}"
echo -e "Compose Version : ${compose_version}"
echo -e "${BLUE}[NOTE] Silakan logout dan login kembali (atau restart terminal) agar perubahan permission user aktif.${NC}"