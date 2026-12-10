# syntax=docker/dockerfile:1

FROM php:8.3-fpm-alpine AS base
WORKDIR /var/www/html
RUN apk add --no-cache icu-libs libzip \
    && apk add --no-cache --virtual .build-deps $PHPIZE_DEPS icu-dev libzip-dev \
    && docker-php-ext-install intl opcache pdo_mysql \
    && apk del .build-deps
COPY docker/php/conf.d/app.ini /usr/local/etc/php/conf.d/app.ini

FROM base AS dependencies
COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY composer.json composer.lock ./
RUN composer install --no-interaction --no-progress --prefer-dist --no-dev --no-scripts

FROM base AS dev
RUN apk add --no-cache git
COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
COPY . .
RUN composer install --no-interaction --no-progress --prefer-dist \
    && mkdir -p var/cache var/log \
    && chown -R www-data:www-data var
CMD ["php-fpm"]

FROM base AS build
COPY --from=dependencies /var/www/html/vendor ./vendor
COPY . .
RUN mkdir -p var/cache var/log \
    && php bin/console cache:warmup --env=prod --no-debug

FROM base AS prod
ENV APP_ENV=prod
ENV APP_DEBUG=0
COPY --from=build /var/www/html /var/www/html
RUN chown -R www-data:www-data var
USER www-data
CMD ["php-fpm"]

FROM nginx:1.27-alpine AS nginx-prod
COPY docker/nginx/default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /var/www/html/public /var/www/html/public

