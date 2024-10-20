#!/bin/bash
# even program
for ((i = 0; i <= 10; i++)); do
    if [ $(($i % 2)) -eq 0 ]; then
        echo "$i 是偶数"
    fi
done