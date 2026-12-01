FROM php:8.4-cli

RUN apt-get update && apt-get install -y \
    unzip \
    libsqlite3-dev \
    && docker-php-ext-install pdo_sqlite \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /app

COPY composer.json composer.lock ./
RUN composer install --no-dev --optimize-autoloader --no-scripts --no-interaction

COPY . .

RUN mkdir -p resources/views storage/framework/{sessions,views,cache} storage/logs \
    && php artisan config:cache \
    && php artisan route:cache \
    && php artisan view:cache

RUN mkdir -p database && touch database/database.sqlite
RUN php artisan migrate --force
RUN php artisan db:seed --force

EXPOSE 8080

CMD php artisan serve --host=0.0.0.0 --port=${PORT:-8080}
