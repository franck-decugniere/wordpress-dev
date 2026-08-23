ARG PHP_VERSION=8.4
FROM php:${PHP_VERSION}-apache

ARG TARGETARCH

ENV COMPOSER_ALLOW_SUPERUSER=1

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        unzip \
        zip \
        curl \
        mariadb-client \
        libicu-dev \
        libzip-dev \
        libxml2-dev \
        libonig-dev \
        libpng-dev \
        libjpeg62-turbo-dev \
        libfreetype6-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        mysqli \
        pdo_mysql \
        intl \
        zip \
        mbstring \
        xml \
        gd \
        opcache \
    && pecl install xdebug \
    && docker-php-ext-enable xdebug \
    && a2enmod rewrite headers expires \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY --from=wordpress:php8.4-apache /usr/src/wordpress /tmp/wordpress

RUN cp -a /tmp/wordpress/. /usr/src/wordpress/ \
    && rm -rf /tmp/wordpress \
    && chown -R www-data:www-data /usr/src/wordpress

WORKDIR /var/www/html

RUN printf '%s\n' \
    '<?php' \
    'require_once "/usr/src/wordpress/wp-load.php";' \
    > /tmp/healthcheck.php

COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint-dev.sh
RUN chmod +x /usr/local/bin/docker-entrypoint-dev.sh

ENTRYPOINT ["docker-entrypoint-dev.sh"]
CMD ["apache2-foreground"]
