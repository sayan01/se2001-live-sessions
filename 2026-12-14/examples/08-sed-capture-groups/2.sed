# delete the second field (keep field 1, drop field 2)
# run: sed -Ef 2.sed < input.txt
s/^([^ ]+) [^ ]+ /\1 /
