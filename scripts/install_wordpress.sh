#!/bin/bash

LOG="logs/wordpress_install.log"

echo "Downloading WordPress..." | tee -a $LOG

cd /tmp

wget https://wordpress.org/latest.tar.gz >> $LOG 2>&1

tar -xzf latest.tar.gz >> $LOG 2>&1

echo "Deploying WordPress files..." | tee -a $LOG

sudo rm -rf /var/www/html/*

sudo cp -r wordpress/* /var/www/html/

sudo chown -R www-data:www-data /var/www/html

sudo chmod -R 755 /var/www/html

echo "WordPress files installed successfully." | tee -a $LOG
