#!/usr/bin/env bash

function count_files {
    find . -maxdepth 1 -type f | wc -l
}

correct=$(count_files)
echo "How many files are in the current directory?"

while true
 do
    echo "Enter your guess:"
    if ! read -r guess; then
        exit 1
    fi
    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a non-negative integer."
        continue
    fi
    if [[ $((10#$guess)) -lt $correct ]]; then
        echo "Too low! Try again."
    elif [[ $((10#$guess)) -gt $correct ]]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
