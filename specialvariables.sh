#!/bin/bash

############ SPECIAL VARIABLES ###############

echo "All args passed to the script: $@"
echo "Number of args passed to the script: $#"
echo "First Variable: $1"
echo "script name: $0"
echo "realPath : $(realpath $0)"
echo "who is running : $USER"
echo "Directory of the current script : $PWD"
echo "Home Directory of the current user : $HOME"
echo "PID of the current script : $$"
sleep 10 &
echo "PID of the command running background : $!"
wait $!
echo "Line Number : $LINENO"
echo "Previous command exit status : $?"
echo "Total time take to execute for this script : $SECONDS"




