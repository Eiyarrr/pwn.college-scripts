#!/bin/bash

DOJO_NEXT="$HOME/scripts/dojo-next.sh"

history -a
last_cmd=$(tail -n 1 ~/.bash_history)
output=$(eval "$last_cmd")

while IFS= read -r line; do
    if [[ "$line" == *"pwn.college{"* ]]; then
        flag=$(grep -oE 'pwn\.college\{[^}]+\}' <<< "$line")
        dsout=$(dojo submit "$flag" 2>&1)

        errorSolve='${DOJO_API}/dojos/${dojo}/${module}/${challenge}/solve'
        cleanSolve="Successfully solved the challenge!"
        alreadySolved="Challenge has already been solved!"
        while IFS= read -r line; do
            if grep -Fq "$errorSolve" <<< "$line"; then
                echo "Challenge solved!"
                if [[ -x "$DOJO_NEXT" ]]; then
                    "$DOJO_NEXT"
                    exit 0
                fi
                exit 0
            elif grep -Fq "$cleanSolve" <<< "$line"; then
                echo "Challenge solved!"
                if [[ -x "$DOJO_NEXT" ]]; then
                    "$DOJO_NEXT"
                    exit 0
                fi
                exit 0
            elif grep -Fq "$alreadySolved" <<< "$line"; then
                echo "Challenge solved!"
                if [[ -x "$DOJO_NEXT" ]]; then
                    "$DOJO_NEXT"
                    exit 0
                fi
                exit 0
            fi
        done <<< "$dsout"
        echo "Could not verify if challenge was solved."
        exit 1
    fi
done <<< "$output"

echo "Could not find flag in output of previous command."
exit 2
