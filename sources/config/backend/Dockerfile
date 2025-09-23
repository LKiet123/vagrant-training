FROM php:8.2.12-apache

# Declare composer version
ENV COMPOSER_VERSION=2.7.7

RUN apt-get update \
    && apt-get install -y \
        curl \
        zip \
        unzip \
        git \
        supervisor \
        libpng-dev \
        libpq-dev \
        libzip-dev \
        libexif-dev \
        gnupg \
        tzdata \
    && docker-php-ext-install \
        bcmath \
        gd \
        opcache \
        sockets \
        zip \
        exif \
        pdo_mysql \
        mysqli \
        && docker-php-ext-enable pdo_mysql mysqli

RUN pecl install xdebug \
    && docker-php-ext-enable xdebug

ENV APACHE_DOCUMENT_ROOT /var/www/html

 RUN chmod 644 /etc/apache2/sites-available/000-default.conf

# Set proper permissions for web files
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

# Enable necessary Apache modules
RUN a2enmod rewrite headers ssl

# Create PHP error log directory
RUN mkdir -p /var/log/apache2
RUN touch /var/log/apache2/php_errors.log
RUN chown www-data:www-data /var/log/apache2/php_errors.log
RUN chmod 644 /var/log/apache2/php_errors.log

# Install Composer with specified version
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer --version=$COMPOSER_VERSION

RUN useradd -ms /bin/bash -u 1000 app

#COPY start /usr/local/bin/

#CMD [ "start" ]