# WRONG min: starts at 0, so no line is ever smaller
# run: gawk -f 2.awk < input.csv
BEGIN { FS = ","; min = 0 }
$4 < min { min = $4; name = $2 }
END { print "Lowest:", name, min }
