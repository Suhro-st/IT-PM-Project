FROM php:8.2-apache

# Install ekstensi PHP yang dibutuhkan MySQL/MariaDB
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Aktifkan modul Apache
RUN a2enmod rewrite headers

# Salin konfigurasi VirtualHost Apache
COPY docker/apache-vhost.conf /etc/apache2/sites-available/000-default.conf

# Salin kode aplikasi ke DocumentRoot
WORKDIR /var/www/html
COPY . /var/www/html

# Salin dan beri izin eksekusi pada entrypoint script
COPY docker/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/docker-entrypoint.sh \
    && chmod +x /usr/local/bin/docker-entrypoint.sh \
    && chown -R www-data:www-data /var/www/html

EXPOSE 80

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["apache2-foreground"]
