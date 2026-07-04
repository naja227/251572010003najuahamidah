FROM nginx:alpine

ARG NAMA
ARG NIM
ARG PRODI
ARG KAMPUS
ARG MINAT
ARG ALASAN
ARG CITA

COPY html/ /usr/share/nginx/html/

RUN sed -i \
    -e "s/NAMA_PLACEHOLDER/${NAMA}/g" \
    -e "s/NIM_PLACEHOLDER/${NIM}/g" \
    -e "s/PRODI_PLACEHOLDER/${PRODI}/g" \
    -e "s/KAMPUS_PLACEHOLDER/${KAMPUS}/g" \
    -e "s/MINAT_PLACEHOLDER/${MINAT}/g" \
    -e "s/ALASAN_PLACEHOLDER/${ALASAN}/g" \
    -e "s/CITA_PLACEHOLDER/${CITA}/g" \
    /usr/share/nginx/html/index.html

EXPOSE 80
