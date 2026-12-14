# print names of students in CSE
# run: gawk -f 1.awk < input.csv
BEGIN { FS = "," }
$3 == "CSE" { print $2 }
