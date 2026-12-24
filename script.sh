#!/bin/bash

user_id=$(id -u)

if [ $user_id -ne 0 ]; then
	echo "Please run with sudo access"
	exit 1
fi

