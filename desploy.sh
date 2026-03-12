#!/bin/bash

set -e

mkdir -p logs

echo "Starting WordPress deployment..."

bash scripts/install_stack.sh
bash scripts/setup_database.sh
bash scripts/install_wordpress.sh
bash scripts/install_wpcli.sh
bash scripts/configure_wordpress.sh
bash scripts/install_content.sh
bash scripts/monitor.sh

echo "Deployment finished."
echo "Open browser: http://localhost"
