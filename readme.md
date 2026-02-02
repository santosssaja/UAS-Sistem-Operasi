# UAS - Sistem Operasi

Repository ini berisi implementasi Ujian Akhir Semester mata kuliah Sistem Operasi.

## Struktur Direktori Project

```text
sistem-operasi-uas/
├── virtualization/
│   ├── screenshots/
│   │   ├── vm-install.png
│   │   ├── network-config.png
│   │   └── shared-folder.png
│   └── README-virtualization.md
├── containerization/
│   ├── Dockerfile
│   ├── docker-compose.yml
│   ├── app/
│   │   ├── index.html
│   │   └── app.js
│   └── README-docker.md
└── analysis/
    ├── comparison-report.md
    └── laporan-uas.pdf

```


## Checklist Implementasi

- [x] VM Ubuntu Server terinstall dan berjalan
- [x] Konfigurasi jaringan NAT dengan port forwarding
- [x] Shared folder antara host dan guest
- [x] Dockerfile dibuat dengan best practices
- [x] docker-compose.yml dengan 2 services (web + database)
- [x] Aplikasi dapat diakses di http://localhost:8080
- [x] Analisis perbandingan VM vs Container lengkap