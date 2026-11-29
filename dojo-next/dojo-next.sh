#!/bin/bash

if [[ "$1" == "init" ]]; then
    if [[ $2 ]]; then
        echo "$2" > dojo-index
    else
        echo "0" > dojo-index
    fi
    exit 0
fi

read -r index < "dojo-index"
if [[ ! "$index" =~ ^[0-9]+$ ]]; then
    echo "Invalid index; try running this command with args 'init [index]'"
    exit 1
fi

echo "Valid index: $index"

raw_list=$(dojo list)
read -r -a list <<< "$raw_list"

if [[ $index -ge ${#list[@]} ]]; then
    echo "You have reached the end of this section! Go to the next and run this command with the arg 'init' to reset the index to 0!"
    exit 0
fi

((index++))
echo "$index" > dojo-index
((index--))

echo "Waiting for 1 second for changes to be saved before starting"
sleep(1)

dojo start "${list[]}"
