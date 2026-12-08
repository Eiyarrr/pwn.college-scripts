#!/bin/bash

history -a
last_cmd=$(tail -n 1 ~/.bash_history)
output=$(eval "$last_cmd")

while IFS= read -r line; do
    if [[ "$line" == *"pwn.college{"* ]]; then
        flag=$(grep -oE 'pwn\.college\{[^}]+\}' <<< "$line")
        dsout=$(dojo submit "$flag" 2>&1)

        errorSolve='${DOJO_API}/dojos/${dojo}/${module}/${challenge}/solve'
        cleanSolve="Successfully solved the challenge!"
        while IFS= read -r line; do
            if grep -Fq "$errorSolve" <<< "$line"; then
                echo "Challenge solved!"
                exit 0
            fi
            if grep -Fq "$cleanSolve" <<< "$line"; then
                echo "Challenge solved!"
                exit 0
            fi
        done <<< "$dsout"
        echo "Could not verify if challenge was solved."
        exit 1
    fi
done <<< "$output"

echo "Could not find flag in output of previous command."
exit 2
