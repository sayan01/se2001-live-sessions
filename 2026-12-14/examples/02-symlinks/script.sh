#!/usr/bin/env bash
# relative symlinks: target is relative to the LINK directory

mkdir -p demo/releases demo/current
touch demo/releases/{v1,v2}.txt

# WRONG: path is relative to where we run the command, link is broken
ln -s demo/releases/v1.txt demo/current/wrong.txt

# RIGHT: from inside demo/current, go up one level, then into releases
ln -s ../releases/v1.txt demo/current/latest.txt

ls -l demo/current
readlink demo/current/latest.txt

# test if the link works
[[ -e demo/current/wrong.txt ]]  || echo "wrong.txt is broken"
[[ -e demo/current/latest.txt ]] && echo "latest.txt works"

# move the link to a new target
ln -sf ../releases/v2.txt demo/current/latest.txt
readlink demo/current/latest.txt
