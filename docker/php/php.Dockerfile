FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    build-essential libpng-dev \
    libjpeg62-turbo-dev libfreetype6-dev \
    locales zip jpegoptim optipng pngquant gifsicle \
    vim unzip git curl libpq-dev libonig-dev libzip-dev && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install pdo_mysql mbstring zip exif pcntl gd && \
    pecl install xdebug && docker-php-ext-enable xdebug && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

RUN groupadd -g 1000 www \
    && useradd -u 1000 -ms /bin/bash -g www www

COPY --chown=www:www . /var/www/app.local

WORKDIR /var/www/app.local
USER www

EXPOSE 9000
CMD ["php-fpm"]
