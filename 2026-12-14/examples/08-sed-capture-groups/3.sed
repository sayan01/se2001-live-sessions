# two commands: keep only IN lines, then drop the name
# run: sed -Ef 3.sed < input.txt
/ IN /!d
s/^([^ ]+) [^ ]+ /\1 /
