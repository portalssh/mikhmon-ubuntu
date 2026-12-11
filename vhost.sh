#!/usr/bin/env bash
# --- 1. Download dan Ekstrak Mikhmon ---
cd /var/www/html
sudo wget -O mikhmon-ros7.zip https://raw.githubusercontent.com/portalssh/mikhmon-ubuntu/main/mikhmon-ros7.zip
sudo unzip mikhmon-ros7.zip
sudo mv mikhmonv3-master mikhmon-ros7
rm -rf mikhmon-ros7.zip
cd

# --- 2. create virtualhost ---
sudo tee /etc/apache2/sites-available/mikhmon-ros7.conf > /dev/null <<EOF

<VirtualHost *:8081>
  ServerAdmin webmaster@localhost
  DocumentRoot /var/www/html/mikhmon-ros7
</VirtualHost>

EOF

# --- 3. Atur Hak Akses (Permission) Folder ---
sudo chown -R www-data:www-data /var/www/html/mikhmon-ros7
sudo chmod -R 755 /var/www/html/mikhmon-ros7

# --- 4. Aktifkan Virtualhost ---
sudo a2ensite mikhmon-ros7.conf

# --- 5. Restart service apache2 ---
systemctl reload apache2
