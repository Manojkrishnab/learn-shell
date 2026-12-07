#!/bin/bash

var1=10
var2=20

echo "$var1 + $var2"
echo "$(($var1+$var2))"

var3="Manoj"
echo "$(($var1+$var2+$var3))"

declare -i COUNT=5
COUNT=COUNT+3

echo "Count is: $COUNT"

FRUITS=("Apple" "Banana" "Orange")
echo "All fruits: ${FRUITS[@]}"

name="Manoj"
echo "${name} Krishna"