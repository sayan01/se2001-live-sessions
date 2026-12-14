# highest marks among ALL students
# run: gawk -f 1.awk < input.csv
BEGIN { FS = "," }
NR == 1 || $4 > max { max = $4; name = $2 }
END { print "Topper:", name, max }
