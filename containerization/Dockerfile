# Dockerfile - Nginx dengan Alpine Linux (ringan)
FROM nginx:1.24-alpine

# Label untuk dokumentasi
LABEL maintainer="Mahasiswa UAS <mahasiswa@kampus.ac.id>"
LABEL description="Web server untuk UAS Sistem Operasi"

# Copy file aplikasi ke direktori default Nginx
COPY app/. /usr/share/nginx/html/

# Fix permissions & ownership
RUN chown -R nginx:nginx /usr/share/nginx/html && chmod -R 755 /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Health check untuk monitoring
HEALTHCHECK --interval=30s --timeout=3s \
    CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

# Jalankan nginx di foreground
CMD ["nginx", "-g", "daemon off;"]
