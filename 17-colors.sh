#!/bin/bash

user_id=$(id -u)

logs_folder="/var/logs/shell-practice"
logs_file="${logs_folder}/${0}.log"

# Defining colors
RED=$'\e[31m'
GREEN=$'\e[32m'
YELLOW=$'\e[33m'
NO_COLOR=$'\e[0m'

if [[ ${user_id} -ne 0 ]]; then
    echo -e "${RED}Please run this script as root${NO_COLOR}"
    exit 1
fi

mkdir -p $logs_folder

echo "Script started execution at: $(date +'%F %T')" >>$logs_file

validate(){
    if [ $1 -ne 0 ]; then
        echo -e "${2}..${RED}FAILED${NO_COLOR}" | tee -a $logs_file
        exit 1
    else
        echo -e "${2}..${GREEN}SUCCESS${NO_COLOR}" | tee -a $logs_file
    fi
}

for package in $@
do
    dnf list installed $package &>> $logs_file
    if [[ $? -ne 0 ]]; then
        echo "Going to install: ${package}"
        dnf install $package -y &>> $logs_file
        validate $? "Installing ${package}"
    else
        echo -e "${package} already installed...${YELLOW}SKIPPING${NO_COLOR}"
    fi
done
