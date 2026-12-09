#!/bin/bash

# Define variables
start=1
max_limit=5

read -p "Write skip num" skip_num
for (( i=start; i<=max_limit; i++ )); do
    if [ "$i" -eq "$skip_num" ]; then
        echo "Skipping number $i"
    else
        echo "Processing item $i of $max_limit"
    fi
done
