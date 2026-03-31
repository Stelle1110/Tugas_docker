FROM nginx:alpine

# Hapus default config
RUN rm -rf /usr/share/nginx/html/*

# Copy file html ke nginx
COPY index.html /usr/share/nginx/html/

# Expose port 9090
EXPOSE 9090

# Ganti config nginx agar pakai port 9090
RUN sed -i 's/listen       80;/listen       9090;/' /etc/nginx/conf.d/default.conf

CMD ["nginx", "-g", "daemon off;"]