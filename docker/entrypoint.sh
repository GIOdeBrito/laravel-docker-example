#!/bin/sh
set -e

echo "Running Docker entrypoint script"

# if vendor folder is missing
# then run composer install
if [ ! -d vendor ]; then
	php composer.phar install --working-dir=./laravel-example/
fi

# If the .env file does not exist
# then we create a new one
if [ ! -f .env ]; then 
	cd ./laravel-example && cp .env.example .env
	
	# We tell artisan to configure an
	# encryption key for our application
	php artisan key:generate
	php artisan config:cache
fi

# If database does not exist
# we create a new one
if [ ! -f database/database.sqlite ]; then
	touch /var/www/html/laravel-example/database/database.sqlite
	
	php /var/www/html/laravel-example/artisan migrate
fi

# Start Apache / PHP-FPM
exec "$@"