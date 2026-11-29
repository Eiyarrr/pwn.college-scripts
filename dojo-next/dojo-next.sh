#!/bin/bash

if [[ "$1" == "init" ]]; then
    : > dojo-index
    echo "$2" >> dojo-index
    exit 0
fi
