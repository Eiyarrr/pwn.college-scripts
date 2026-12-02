#!/bin/bash

history -a
last_cmd=$(tail -n 2 ~/.bash_history | head -n 1)
output=$(eval "$last_cmd")

while IFS= read -r line; do
    if [[ "$line" == *"pwn.college{"* ]]; then
        flag=$(grep -oE 'pwn\.college\{[^}]+\}' <<< "$line")
        dojo submit $flag
        exit 0
    fi
done <<< "$output"

echo "Could not find flag in output of previous command."
