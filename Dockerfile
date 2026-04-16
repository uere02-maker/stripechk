FROM php:8.2-apache

# Ativar módulos necessários
RUN docker-php-ext-install mysqli

# Permitir .htaccess (caso use)
RUN a2enmod rewrite

# Copiar arquivos
COPY . /var/www/html/

# Permissões
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
