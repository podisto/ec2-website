#!/bin/bash
apt update -y
apt install -y nginx
systemctl start nginx
systemctl enable nginx
echo "<h1>Hello World from Nginx!</h1>" > /var/www/html/index.html
systemctl reload nginx