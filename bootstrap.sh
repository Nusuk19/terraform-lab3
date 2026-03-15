#!/bin/bash
set -e

WEB_PORT="${web_port}"
SERVER_NAME="${apache_server_name}"
DOC_ROOT="${apache_doc_root}"
PROJECT="${project_name}"
VARIANT="${variant_num}"

# ─── Update & install Apache2 ───────────────────────────────────────────────
apt-get update -y
apt-get install -y apache2

# ─── Create DocumentRoot ────────────────────────────────────────────────────
mkdir -p "$DOC_ROOT"

# ─── Create index.html ──────────────────────────────────────────────────────
cat > "$DOC_ROOT/index.html" <<HTML
<!DOCTYPE html>
<html lang="uk">
<head>
  <meta charset="UTF-8">
  <title>Lab3 – Variant $VARIANT</title>
  <style>
    body { font-family: Arial, sans-serif; text-align: center; margin-top: 80px; background: #f4f4f4; }
    h1   { color: #2c3e50; }
    p    { color: #555; }
  </style>
</head>
<body>
  <h1>&#128640; Terraform Lab 3 – Variant $VARIANT</h1>
  <p>Project: <strong>$PROJECT</strong></p>
  <p>Port: <strong>$WEB_PORT</strong></p>
  <p>DocumentRoot: <strong>$DOC_ROOT</strong></p>
</body>
</html>
HTML

# ─── Set ownership ──────────────────────────────────────────────────────────
chown -R www-data:www-data "$DOC_ROOT"
chmod -R 755 "$DOC_ROOT"

# ─── Configure custom port ──────────────────────────────────────────────────
sed -i "s/^Listen 80$/Listen $WEB_PORT/" /etc/apache2/ports.conf

# ─── Create VirtualHost config ──────────────────────────────────────────────
cat > /etc/apache2/sites-available/lab3-var${variant_num}.conf <<VHOST
<VirtualHost *:$WEB_PORT>
    ServerName $SERVER_NAME
    DocumentRoot $DOC_ROOT

    <Directory "$DOC_ROOT">
        Options Indexes FollowSymLinks
        AllowOverride None
        Require all granted
    </Directory>

    ErrorLog  \$${APACHE_LOG_DIR}/lab3-var${variant_num}-error.log
    CustomLog \$${APACHE_LOG_DIR}/lab3-var${variant_num}-access.log combined
</VirtualHost>
VHOST

# ─── Fix global config: allow access to new DocRoot ─────────────────────────
cat >> /etc/apache2/apache2.conf <<GLOBALFIX

<Directory "$DOC_ROOT">
    Options Indexes FollowSymLinks
    AllowOverride None
    Require all granted
</Directory>
GLOBALFIX

# ─── Disable default site, enable new one ───────────────────────────────────
a2dissite 000-default.conf || true
a2ensite lab3-var${variant_num}.conf

# ─── Restart Apache ─────────────────────────────────────────────────────────
systemctl enable apache2
systemctl restart apache2
