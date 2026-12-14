# print names with marks above 70
# run: gawk -f 2.awk < input.csv
BEGIN { FS = "," }
$4 > 70 { print $2, $4 }
