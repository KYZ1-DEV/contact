#!/bin/sh
set -e

echo "Initializing Laravel app..."

# Install Laravel via installer if src empty
if [ ! -f src/artisan ]; then
    echo "Creating new Laravel Livewire Starter Kit..."
    composer create-project laravel/laravel src --stability=dev --prefer-dist
    cd src
    composer require livewire/livewire
fi

cd src

# Generate app key
php artisan key:generate

# Run migrations
php artisan migrate || echo "No migrations to run"

echo "Initialization complete."
exec "$@"
