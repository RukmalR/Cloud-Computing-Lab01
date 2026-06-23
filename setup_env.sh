#!/bin/bash

# ====================================================================
# Cloud Computing Lab 01 - Environment Setup Script
# Student: Rukmal
# ====================================================================

echo "Starting automated environment setup..."

# 1. Create directory structure
echo "Creating directory structure..."
sudo mkdir -p /workspace/secure_data

# 2. Create configuration file
echo "Initializing configuration file..."
sudo touch /workspace/secure_data/config.cfg

# 3. Set strict file permissions (640: Owner-RW, Group-R, Others-None)
echo "Enforcing file permissions..."
sudo chmod 640 /workspace/secure_data/config.cfg

# 4. Update repository and install Nginx Web Server
echo "Updating packages and installing Nginx..."
sudo apt update -y
sudo apt install nginx -y

# 5. Start and enable Nginx service
echo "Starting Nginx service..."
sudo systemctl start nginx
sudo systemctl enable nginx

echo "===================================================================="
echo "Environment Setup Completed Successfully!"
echo "===================================================================="
