#!/usr/bin/env bash
# make a project layout in the current directory

mkdir -p project/{src,docs,tests}
touch project/src/{main,util}.py
touch project/docs/README.md
touch project/tests/test_{main,util}.py

find project | sort
