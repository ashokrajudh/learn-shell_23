#!/bin/bash

user_id=$(id -u)
logs_folder="/var/logs/shell_practice"
logs_file="${logs_folder}/${0}.log"

#validate whether use is having sudo access or not

if [ $user_id -ne 0 ]; then
	echo "Please run this script with sudo access"
	exit 1
fi

mkdir -p $logs_folder

echo "Script Started Execution at $(date +%F %T)" &>> $logs_file

validate() {
	if [ $? -ne 0 ]; then
		echo "${2}..FAILED" | tee -a $logs_file
		exit 1
	else
		echo "${2}..SUCCESS" | tee -a $logs_file

	fi

}

for package in $@; do
	dnf list installed $package &>>$logs_file
	if [ $? -ne 0 ]; then
		echo "Going to install : ${package}"
		dnf install $package -y &>>$logs_file
		validate $? "Installing ${package}"
	else
		echo "${package} is already installed....SKIPPING"

	fi

	echo "Going To Install : ${package}"

done

	echo "Script Ended Execution at $(date +%F %T)" &>> $logs_file

