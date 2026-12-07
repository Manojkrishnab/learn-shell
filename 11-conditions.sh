#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
    echo "Please run this script with Sudo access"
    exit 1
fi

echo "Proceeding..."
dnf install nginx -y
echo "Nginx installed successfully"

dnf install mysqlll -y
if [ $? -ne 0 ]; then
    echo "Failed to install Mysql"
    exit 1
fi
echo "Mysql installed successfully"