#!/bin/bash

LOG="logs/install_stack.log"

echo "Installing server stack..." | tee -a $LOG

sudo apt update >> $LOG 2>&1

sudo apt install -y apache2 php php-mysql libapache2-mod-php mariadb-server wget curl unzip >> $LOG 2>&1

sudo systemctl enable apache2 >> $LOG 2>&1
sudo systemctl start apache2 >> $LOG 2>&1

sudo systemctl enable mariadb >> $LOG 2>&1
sudo systemctl start mariadb >> $LOG 2>&1

echo "Apache, PHP and MariaDB installed successfully." | tee -a $LOG
