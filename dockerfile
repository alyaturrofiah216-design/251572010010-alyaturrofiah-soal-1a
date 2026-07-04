# 1. Menggunakan base image Nginx Alpine yang ringan sesuai soal
FROM nginx:alpine

# 2. Mendefinisikan argumen build (ARG) untuk menangkap data dari compose
ARG NAMA
ARG NIM
ARG PRODI
ARG KAMPUS
ARG MINAT
ARG ALASAN
ARG CITA

# 3. Menyalin seluruh isi folder html ke dalam direktori sementara di container
COPY html /tmp/html

# 4. Menggunakan perintah 'sed' untuk mengganti PLACEHOLDER secara otomatis
RUN sed -i "s|NAMA_PLACEHOLDER|${NAMA}|g" /tmp/html/index.html && \
    sed -i "s|NIM_PLACEHOLDER|${NIM}|g" /tmp/html/index.html && \
    sed -i "s|PRODI_PLACEHOLDER|${PRODI}|g" /tmp/html/index.html && \
    sed -i "s|KAMPUS_PLACEHOLDER|${KAMPUS}|g" /tmp/html/index.html && \
    sed -i "s|MINAT_PLACEHOLDER|${MINAT}|g" /tmp/html/index.html && \
    sed -i "s|ALASAN_PLACEHOLDER|${ALASAN}|g" /tmp/html/index.html && \
    sed -i "s|CITA_PLACEHOLDER|${CITA}|g" /tmp/html/index.html && \
    mv /tmp/html/* /usr/share/nginx/html/

# 5. Membuka port internal Nginx
EXPOSE 80
