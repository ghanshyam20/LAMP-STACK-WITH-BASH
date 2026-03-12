#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$BASE_DIR/logs"

mkdir -p "$LOG_DIR"

echo "Starting WordPress deployment..."

bash "$BASE_DIR/scripts/install_stack.sh"
bash "$BASE_DIR/scripts/setup_database.sh"
bash "$BASE_DIR/scripts/install_wordpress.sh"
bash "$BASE_DIR/scripts/install_wpcli.sh"
bash "$BASE_DIR/scripts/configure_wordpress.sh"
bash "$BASE_DIR/scripts/install_content.sh"
bash "$BASE_DIR/scripts/monitor.sh"

echo "Deployment finished."
echo "Open browser: http://localhost"
