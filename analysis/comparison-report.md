## Analisis Perbandingan VM vs Container

### Tabel Perbandingan Komprehensif

| Aspek | Virtual Machine (VirtualBox) | Container (Docker) |
|-------|------------------------------|-------------------|
| **Waktu Booting** | 30-60 detik | 1-3 detik |
| **Ukuran Image** | 2-10 GB | 50-1000 MB |
| **RAM Usage** | 1-4 GB per VM | 50-200 MB per container |
| **CPU Overhead** | 10-20% | < 5% |
| **Isolasi** | Full (Hypervisor level) | Partial (Kernel level) |
| **Portabilitas** | Berat, perlu export/import | Ringan, push/pull ke registry |
| **Keamanan** | Lebih aman (OS terpisah) | Berbagi kernel dengan host |

### Hasil Pengujian Praktis

**1. Waktu Booting**
- Ubuntu VM: **~45 detik** (cold start)
- Nginx Container: **~2 detik** (docker-compose up)

**2. Penggunaan Resource (Idle State)**

*Virtual Machine Ubuntu Server:*
```
CPU: 2-5% (saat idle)
RAM: 1.2 GB (minimum allocated)
Disk: 4-8 GB (setelah instalasi)
```

*Docker Container (Nginx + MySQL):*
```
CPU: < 1% (saat idle)
RAM: 330 MB total (nginx: 30 MB, mysql: 300 MB)
Disk: 1,72 GB total (images)
```

**3. Isolasi Keamanan**

| Aspek Keamanan | VM | Container |
|----------------|-----|-----------|
| Kernel Terpisah | ✅ Ya | ❌ Tidak (shared) |
| Filesystem Terpisah | ✅ Ya | ✅ Ya (namespaces) |
| Network Stack | ✅ Terpisah penuh | ⚠️ Bisa dikonfigurasi |
| Vulnerability Propagation | Rendah | Lebih tinggi |
| Root Escape Risk | Sangat rendah | Perlu konfigurasi ketat |

### Kesimpulan Analisis

**Kapan Pakai VM:**
- Butuh isolasi keamanan maksimal
- Menjalankan OS berbeda (Windows di Linux, dll)
- Testing full system behavior
- Regulatory compliance yang ketat

**Kapan Pakai Container:**
- Microservices architecture
- CI/CD pipeline
- Development environment yang konsisten
- Scaling horizontal yang cepat
- Resource-constrained environment

**Rekomendasi:**
Untuk deployment aplikasi web modern, **Docker** lebih cocok karena overhead rendah dan mudah di-scale. Namun untuk keamanan tingkat enterprise atau menjalankan workload yang tidak dipercaya, **VM** tetap jadi pilihan yang lebih aman.