#!/bin/bash

LOG="$(pwd)/logs/wp_content.log"

echo "Installing WordPress automatically..." | tee -a $LOG

cd /var/www/html

sudo wp core install \
--url="http://localhost" \
--title="Automation Demo Site" \
--admin_user="admin" \
--admin_password="admin123" \
--admin_email="admin@example.com" \
--allow-root >> $LOG 2>&1

echo "Installing theme..." | tee -a $LOG
sudo wp theme install twentytwentythree --activate --allow-root >> $LOG 2>&1

echo "Installing plugins..." | tee -a $LOG
sudo wp plugin install jetpack --activate --allow-root >> $LOG 2>&1
sudo wp plugin install contact-form-7 --activate --allow-root >> $LOG 2>&1

echo "Creating landing page..." | tee -a $LOG
sudo wp post create \
--post_type=page \
--post_title="Welcome" \
--post_status=publish \
--post_content="This WordPress site was deployed automatically using Bash." \
--allow-root >> $LOG 2>&1

echo "WordPress automation finished." | tee -a $LOG
