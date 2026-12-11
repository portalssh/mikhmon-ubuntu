#!/usr/bin/env bash
# --- 1. Download dan Ekstrak Mikhmon ---
cd /var/www/html/mikhmon-ros7
sudo wget -O mikhmon.zip https://raw.githubusercontent.com/portalssh/mikhmon-ubuntu/main/mikhmon-online+PPPoE+isolir.zip
sudo unzip mikhmon.zip
sudo mv mikhmonv3-master mikhmon
rm -rf mikhmon.zip
cd

# --- 2. create virtualhost ---
sudo tee /etc/apache2/sites-available/mik-ros7.conf > /dev/null <<EOF

<VirtualHost *:8090>
  ServerAdmin webmaster@localhost
  DocumentRoot /var/www/html/mikhmon-ros7/mikhmon
</VirtualHost>

EOF

# --- 3. Atur Hak Akses (Permission) Folder ---
sudo chown -R www-data:www-data /var/www/html/mikhmon-ros7/mikhmon
sudo chmod -R 755 /var/www/html/mikhmon-ros7/mikhmon

# --- 4. Aktifkan Virtualhost ---
sudo a2ensite mik-ros7.conf

# --- 5. Restart service apache2 ---
systemctl reload apache2
