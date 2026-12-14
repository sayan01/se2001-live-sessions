# swap the first two fields
# run: sed -Ef 1.sed < input.txt
s/^([^ ]+) ([^ ]+)/\2 \1/
