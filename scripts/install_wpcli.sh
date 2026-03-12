#!/bin/bash

LOG="logs/wpcli.log"

echo "Installing WP-CLI..." | tee -a $LOG

cd /tmp

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar >> $LOG 2>&1

chmod +x wp-cli.phar >> $LOG 2>&1

sudo mv wp-cli.phar /usr/local/bin/wp >> $LOG 2>&1

echo "WP-CLI installed successfully." | tee -a $LOG
