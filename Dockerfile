# Use the official PHP 8.3 image with Apache
FROM php:8.3-apache

WORKDIR /var/www/html

# Install zip and unzip
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    && docker-php-ext-install zip

# Downloads composer
RUN curl -sS https://getcomposer.org/installer | php

# Enables the rewrite module for .htaccess
RUN a2enmod rewrite

COPY docker/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

# Expose port 80
EXPOSE 80

CMD ["apache2-foreground"]