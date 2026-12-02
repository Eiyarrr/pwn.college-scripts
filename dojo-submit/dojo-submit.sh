#!/bin/bash

history -a
last_cmd=$(tail -n 1 ~/.bash_history)
output=$(eval $last_cmd)

while IFS= read -r line; do
    if [[ "$line" == *"pwn.college{"* ]]; then
        flag=$(grep -oE 'pwn\.college\{[^}]+\}' <<< "$line")
        "dojo submit" $flag
        return
    fi
done <<< "$output"

echo "Could not find flag in output of previous command."
