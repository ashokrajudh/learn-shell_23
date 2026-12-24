#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
	echo "Please run with sudo access"
	exit 1
fi

echo "proceeding......"

dnf install nginxsssss -y

if [ $? -ne 0 ]; then

	echo "Nginx Installation is Failed"
	exit 1

else
	echo "Nginx Installation is Success"
fi

dnf install mysqlsssss -y

if [ $? -ne 0 ]; then

	echo "Mysql Installation is Failed"
	exit 1

else
	echo "Mysql Installation is Success"
fi

echo "Still proceeded....."
