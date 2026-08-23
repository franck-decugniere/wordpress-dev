#!/bin/bash
set -e

if [ ! -f /var/www/html/wp-load.php ]; then
    echo "Initializing WordPress files..."

    cp -a /usr/src/wordpress/. /var/www/html/

    mkdir -p /var/www/html/wp-content/plugins
    mkdir -p /var/www/html/wp-content/themes
    mkdir -p /var/www/html/wp-content/uploads

    chown -R www-data:www-data /var/www/html
fi

exec docker-php-entrypoint "$@"
