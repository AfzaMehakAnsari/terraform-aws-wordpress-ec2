#!/bin/bash
# Update system
apt-get update -y
apt-get upgrade -y

# Install Apache, MySQL client, PHP
apt-get install apache2 php php-mysql wget unzip -y

# Start Apache
systemctl start apache2
systemctl enable apache2

# Download latest WordPress
wget https://wordpress.org/latest.zip -P /tmp
unzip /tmp/latest.zip -d /var/www/html/

# Set permissions
chown -R www-data:www-data /var/www/html/wordpress
chmod -R 755 /var/www/html/wordpress

# Restart Apache
systemctl restart apache2
