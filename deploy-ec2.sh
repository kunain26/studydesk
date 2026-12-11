#!/bin/bash
# Deploys StudyDesk on an Ubuntu EC2 instance using Nginx
set -e
sudo apt update
sudo apt install -y nginx
sudo cp index.html /var/www/html/index.html
sudo systemctl enable nginx
sudo systemctl restart nginx
echo "Done. Open http://<your-ec2-public-ip> in your browser."
