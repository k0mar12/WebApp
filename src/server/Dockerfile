# syntax=docker/dockerfile:1.7
FROM php:8.5.11-fpm-alpine

WORKDIR /var/www/server

ARG APP_ENV=production
ARG APP_UID=1000
ARG APP_GID=1000

RUN apk add --no-cache \
        git unzip \
        libzip icu-libs freetype libjpeg-turbo libpng libwebp libpq \
    && apk add --no-cache --virtual .build-deps \
        $PHPIZE_DEPS \
        openssl-dev libzip-dev icu-dev libpq-dev \
        freetype-dev libjpeg-turbo-dev libpng-dev libwebp-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j"$(nproc)" \
        gd intl zip pdo_pgsql bcmath pcntl calendar \
    && pecl install redis \
    && docker-php-ext-enable redis \
    && apk del .build-deps \
    && rm -rf /tmp/pear

RUN apk add --no-cache shadow \
    && usermod -u ${APP_UID} www-data \
    && groupmod -g ${APP_GID} www-data \
    && apk del shadow

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY composer.json ./
# COPY composer.json composer.lock ./
RUN --mount=type=cache,target=/tmp/composer-cache \
    COMPOSER_CACHE_DIR=/tmp/composer-cache \
    composer install --no-scripts --no-autoloader --no-interaction \
    $( [ "$APP_ENV" = "production" ] && echo "--no-dev" )

COPY --chown=www-data:www-data . ./
RUN composer dump-autoload --optimize \
    $( [ "$APP_ENV" = "production" ] && echo "--no-dev" ) \
    && chown -R www-data:www-data /var/www/server

COPY --chmod=755 entrypoint-service.sh /usr/local/bin/
COPY php.ini $PHP_INI_DIR/conf.d/

USER www-data

CMD ["entrypoint-service.sh"]
