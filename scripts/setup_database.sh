#!/bin/bash

LOG="logs/database.log"

echo "Creating WordPress database..." | tee -a $LOG

sudo mysql -e "CREATE DATABASE IF NOT EXISTS wordpress;" >> $LOG 2>&1

sudo mysql -e "CREATE USER IF NOT EXISTS 'wpuser'@'localhost' IDENTIFIED BY 'password';" >> $LOG 2>&1

sudo mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';" >> $LOG 2>&1

sudo mysql -e "FLUSH PRIVILEGES;" >> $LOG 2>&1

echo "Database setup complete." | tee -a $LOG
