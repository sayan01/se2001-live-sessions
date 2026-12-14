#!/usr/bin/env bash
# sum of digits of a number, many ways

n=40719

# 1. one digit per line
echo "$n" | fold -w1
echo "$n" | grep -o .

# 2. join with + and evaluate
echo "$n" | fold -w1 | paste -s -d'+'          # 4+0+7+1+9
echo "$n" | fold -w1 | paste -s -d'+' | bc     # 21

# 3. remove some digits first (here: remove all 9s)
echo "$n" | tr -d '9'                          # 4071

# 4. sed: put + between chars (\B = not a word boundary)
echo "$n" | sed 's/.\B/&+/g'                   # 4+0+7+1+9

# 5. pure bash loop with substrings
sum=0
for (( i = 0; i < ${#n}; i++ )); do
  d=${n:i:1}
  (( sum += d ))
done
echo "$sum"                                    # 21

# 6. bash loop with % and /
m=$n; sum=0
while (( m > 0 )); do
  (( sum += m % 10 ))
  (( m /= 10 ))
done
echo "$sum"                                    # 21
