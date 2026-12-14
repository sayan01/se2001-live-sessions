#!/usr/bin/env bash

echo $(( 2#1010 ))     # 10
echo $(( 8#17 ))       # 15
echo $(( 16#ff ))      # 255

# use a variable
h=1f
echo $(( 16#$h ))      # 31

# add an octal and a hex number, print decimal
a=17; b=a
echo $(( 8#$a + 16#$b ))   # 15 + 10 = 25

# decimal to octal with a loop
n=100
out=""
while (( n > 0 )); do
  out="$(( n % 8 ))$out"
  n=$(( n / 8 ))
done
echo "$out"            # 144
