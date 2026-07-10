FROM php:8.1-apache

# Instalar utilidades necesarias y extensiones de PHP
RUN apt-get update && apt-get install -y curl && rm -rf /var/lib/apt/lists/*
RUN docker-php-ext-install pdo pdo_mysql
RUN a2enmod rewrite
RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf
RUN printf 'ServerName localhost\n' > /etc/apache2/conf-available/servername.conf && a2enconf servername

# Copiar la aplicación al contenedor
COPY . /var/www/html/

# Permitir que Apache sirva los archivos
EXPOSE 80

CMD ["apache2-foreground"]
