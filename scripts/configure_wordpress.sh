#!/bin/bash

LOG="logs/wp_config.log"

echo "Configuring WordPress..." | tee -a $LOG

cd /var/www/html

sudo cp wp-config-sample.php wp-config.php

sudo sed -i "s/database_name_here/wordpress/" wp-config.php
sudo sed -i "s/username_here/wpuser/" wp-config.php
sudo sed -i "s/password_here/password/" wp-config.php

echo "WordPress configuration file created." | tee -a $LOG
