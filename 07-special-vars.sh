#!/bin/bash

echo "All args passed to the script: $@"
echo "No. of args passed to the script: $#"
echo "First arg passed: $1"
echo "Script name is: $0"
echo "Realpath is: $(realpath $0)"
echo "Who is running the current script: $USER"
echo "Directory of the current script is: $PWD"
echo "Home directory of the current user is: $HOME"
echo "PID of the current script is: $$"