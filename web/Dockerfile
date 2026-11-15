FROM php:8.3-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends apache2-utils \
    && rm -rf /var/lib/apt/lists/* \
    && a2enmod rewrite auth_basic authn_file authz_user \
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
COPY apache-entrypoint.sh /usr/local/bin/snap-web-entrypoint
RUN chmod 0755 /usr/local/bin/snap-web-entrypoint
COPY .htaccess firebase-messaging-sw.js /var/www/html/
COPY assets/ /var/www/html/assets/
COPY designs/ /var/www/html/designs/
COPY functions/ /var/www/html/functions/
COPY pages/ /var/www/html/pages/

ENTRYPOINT ["/usr/local/bin/snap-web-entrypoint"]

EXPOSE 80
