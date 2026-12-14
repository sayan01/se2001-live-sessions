#!/usr/bin/env bash
# usage: bash script.sh red
#        bash script.sh blue

echo "number of args: $#"
echo "first arg: $1"

mkdir -p themes active
touch themes/{red,blue}.css

# use the argument inside a path
ln -sf "../themes/${1}.css" active/theme.css
readlink active/theme.css
