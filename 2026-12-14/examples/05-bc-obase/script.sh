#!/usr/bin/env bash

echo "obase=8; 100" | bc          # decimal to octal: 144
echo "obase=16; 255" | bc         # decimal to hex: FF
echo "ibase=16; FF" | bc          # hex to decimal: 255 (use CAPITAL letters)

# hex to octal: set obase FIRST, then ibase
echo "obase=8; ibase=16; FF" | bc # 377

# multiply two hex numbers, print hex
a=1A; b=3
echo "obase=16; ibase=16; $a * $b" | bc   # 4E

# big numbers: bc does not overflow
echo "2^100" | bc
