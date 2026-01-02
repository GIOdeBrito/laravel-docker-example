#!/bin/sh
set -e

echo "Running Docker entrypoint script"

# if vendor folder is missing
# then run composer install
if [ ! -d vendor ]; then
	php composer.phar install --working-dir=./laravel-example/
fi

# Set permissions for Symfony and Laravel
chown -R www-data:www-data /var/www/html/laravel-example/storage /var/www/html/laravel-example/

# Start Apache / PHP-FPM
exec "$@"