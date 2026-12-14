# keep lines where the LAST field is a two digit number starting with 9
# run: sed -Ef 1.sed < input.txt
/ 9[0-9]$/!d
