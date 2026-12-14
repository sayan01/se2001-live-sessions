# highest and lowest marks, only for students who paid the fee
# use a flag (seen) to set the start value from the first matching line
# run: gawk -f 3.awk < input.csv
BEGIN { FS = "," }

$5 == "yes" {
  if (!seen || $4 > max) { max = $4; top = $2 }
  if (!seen || $4 < min) { min = $4; low = $2 }
  seen = 1
}

END {
  print "Highest:", top
  print "Lowest:", low
}
