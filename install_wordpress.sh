#!/bin/bash

yum update -y

yum install -y httpd php php-mysqlnd wget unzip

systemctl enable --now httpd

cd /tmp

wget https://wordpress.org/latest.zip

unzip latest.zip

cp -r wordpress/* /var/www/html/

chown -R apache:apache /var/www/html

chmod -R 755 /var/www/html

systemctl restart httpd