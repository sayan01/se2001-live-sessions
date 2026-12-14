# count students who have fee paid (field 5 is yes)
# run: gawk -f 3.awk < input.csv
BEGIN { FS = "," }
$5 == "yes" { count++ }
END { print "Paid:", count }
