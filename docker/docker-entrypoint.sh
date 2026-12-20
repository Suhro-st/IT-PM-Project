#!/usr/bin/env bash
set -e

# Sesuaikan port Apache jika variabel lingkungan PORT diset (misalnya di cloud PaaS)
if [ -n "${PORT:-}" ] && [ "${PORT}" != "80" ]; then
    sed -i "s/Listen 80/Listen ${PORT}/g" /etc/apache2/ports.conf
    sed -i "s/<VirtualHost \*:80>/<VirtualHost *:${PORT}>/g" /etc/apache2/sites-available/000-default.conf
fi

# Pastikan direktori images dapat ditulis jika diperlukan upload
if [ -d /var/www/html/images ]; then
    chown -R www-data:www-data /var/www/html/images
fi

exec "$@"
