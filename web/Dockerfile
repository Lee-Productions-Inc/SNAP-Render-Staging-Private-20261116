FROM php:8.3-apache

RUN a2enmod rewrite \
    && printf '%s\n' \
        '<Directory /var/www/html>' \
        '    Options FollowSymLinks' \
        '    AllowOverride All' \
        '    Require all granted' \
        '</Directory>' \
        'DirectoryIndex pages/Login/login.php index.php index.html' \
        > /etc/apache2/conf-available/snap-site.conf \
    && a2enconf snap-site

WORKDIR /var/www/html
COPY .htaccess firebase-messaging-sw.js /var/www/html/
COPY assets/ /var/www/html/assets/
COPY designs/ /var/www/html/designs/
COPY functions/ /var/www/html/functions/
COPY pages/ /var/www/html/pages/

EXPOSE 80
