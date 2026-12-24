#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
	echo "Please run with sudo access"
	exit 1
fi

echo "proceeding......"

validate() {

	if [ $1 -ne 0 ]; then

		echo "${2}...is Failed"
		exit 1

	else
		echo "${2}... is Success"
	fi
}

dnf install nginx -y
validate $? "Nginx installation"

dnf install mysql -y
validate $? "Mysql installation"

echo "Still proceeded....."
