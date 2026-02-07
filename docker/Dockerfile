# ===== STAGE 1: build dependencies =====
FROM php:8.3-cli AS builder

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    unzip \
    curl \
    git \
    libzip-dev \
    libonig-dev \
    && docker-php-ext-install pdo_mysql zip

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy composer files & install
COPY composer.json composer.lock ./
RUN composer install --no-dev --optimize-autoloader

# Copy app source
COPY . .

# ===== STAGE 2: production =====
FROM ghcr.io/frankenphp/frankenphp:latest AS runtime

WORKDIR /app

# Copy built app
COPY --from=builder /app /app

# Copy Caddyfile
COPY docker/Caddyfile /etc/caddy/Caddyfile

# Set environment
ENV APP_ENV=production
ENV APP_DEBUG=false
ENV APP_KEY=

EXPOSE 80
CMD ["frankenphp", "server"]
