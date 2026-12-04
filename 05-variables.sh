#!/bin/bash

START_TIME=$(date +%s)

echo "Script started at $(date)"

# Sleep for 10 seconds
sleep 10

END_TIME=$(date +%s)

echo "Script ended at $(date)"

echo "Script took $END_TIME - $START_TIME seconds to complete"