#!/bin/bash

ip=$1
IFS='.' read -r a b c d <<< "$ip"

to_bin() {
    n=$1
    bin=""
    for i in 7 6 5 4 3 2 1 0; do
        bin="${bin}$(( (n >> i) & 1 ))"
    done
    echo $bin
}

echo "$(to_bin $a).$(to_bin $b).$(to_bin $c).$(to_bin $d)"
