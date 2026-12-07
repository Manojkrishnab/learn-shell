#!/bin/bash

echo "Please enter your marks:"
read marks

if [ "$marks" -lt 33 ]; then
    echo "Fail"
elif [ "$marks" -ge 33 -a "$marks" -lt 50 ]; then
    echo "Pass"
elif [ "$marks" -ge 50 -a "$marks" -lt 75 ]; then
    echo "Good"
elif [ "$marks" -ge 75 -a "$marks" -lt 90 ]; then
    echo "Very Good"
elif [ "$marks" -ge 90 -a "$marks" -lt 100 ]; then
    echo "Excellent"
else
    echo "Invalid marks"
fi

echo "END"