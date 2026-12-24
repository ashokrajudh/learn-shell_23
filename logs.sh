#!/bin/bash

user_id=$(id -u)
logs_folder="/var/logs/shell-practice"
logs_file="${logs_folder}/${0}.log"

if [ $user_id -ne 0 ]; then
	echo "Please run with sudo access"
	exit 1
fi

mkdir -p $logs_folder

echo "Script Started Execution at $(date +"%F %T")"


validate() {

	if [ $1 -ne 0 ]; then

		echo "${2}...is Failed" | tee -a $logs_file
		exit 1

	else
		echo "${2}... is Success" | tee -a $logs_file
	fi
}

dnf install nginx -y &>> $logs_file
validate $? "Nginx installation"

dnf install mysql -y &>> $logs_file
validate $? "Mysql installation"

echo "Script Ended Execution at $(date +"%F %T")"

