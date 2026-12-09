#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
    echo "Please try with Sudo access"
    exit 1
fi

function validate(){ 
    if [ $1 -ne 0 ]; then
        echo "${2}...FAILED"
        exit 1
    else
        echo "${2}...SUCCESS"
    fi
}

echo "Processing..."
dnf install nginx -y
validate $? "Nginx installation"
dnf install mysql -y
validate $? "MySQL installation"

echo "Installation Completed"