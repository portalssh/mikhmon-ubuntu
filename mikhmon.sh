#!/usr/bin/env bash
# ==========================================================
#  LAMP Stack Secure Installer (Modular)
#  Author: Mosudi I. O., imosudi
#  Version: 1.0
#  Date: 2024-06-15
# ==========================================================
# install.sh - Main installation script

# --- 1. Update Sistem dan Repositori PHP ---
sudo apt update && sudo apt upgrade -y
sudo apt install wget unzip -y

# --- 2. Install Apache dan Ekstensi PHP ---
sudo apt install apache2 php8.1 php8.1-gd php8.1-curl php8.1-xml php8.1-mbstring php8.1-zip wget unzip -y

# --- 3. Download dan Ekstrak Mikhmon ---
cd /var/www/html
sudo wget -O mikhmon.zip https://codeload.github.com/laksa19/mikhmonv3/zip/master
sudo unzip mikhmon.zip
sudo mv mikhmonv3-master mikhmon
rm -rf mikhmon.zip
cd

# --- 4. create virtualhost ---
sudo tee /etc/apache2/sites-available/mikhmon.conf > /dev/null <<EOF

<VirtualHost *:80>
  ServerAdmin webmaster@localhost
  DocumentRoot /var/www/html/mikhmon
</VirtualHost>

EOF

# --- 5. Atur Hak Akses (Permission) Folder ---
sudo chown -R www-data:www-data /var/www/mikhmon
sudo chmod -R 755 /var/www/html/mikhmon

# --- 6. Disable config default apache2 ---
sudo a2dissite 000-default

# --- 7. Aktifkan Virtualhost ---
sudo a2ensite mikhmon.conf

# --- 8. Restart service apache2 ---
systemctl reload apache2
