#!/usr/bin/env bash
set -e

php artisan view:cache || true

php artisan db:seed --force || true
php artisan storage:link || true

#!/usr/bin/env bash
# exit on error
set -o errexit

# Install PHP dependencies
composer install --no-dev --optimize-autoloader

# Run migrations
php artisan migrate --force

# Cache config and routes
php artisan config:cache
php artisan route:cache

# Start the server
php artisan serve --host 0.0.0.0 --port 10000
