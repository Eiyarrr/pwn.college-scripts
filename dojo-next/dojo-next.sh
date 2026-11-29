#!/bin/bash

if [[ "$1" == "init" ]]; then
    : > dojo-index
    if [[ $2 ]]; then
        echo "$2" >> dojo-index
    else
        echo "0" >> dojo-index
    fi
    exit 0
fi

read -r line < "dojo-index"
if [[ ! "$line" =~ ^[0-9]+$ ]]; then
    echo "Invaild index; try running this command with args 'init [index]'"
    exit 1
fi

echo "Vaild index: $line"
