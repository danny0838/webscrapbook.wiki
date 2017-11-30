#!/bin/sh
# Version: 1.0.2
# Author: Danny Lin
# License: MIT
#
for f in "$@"; do
  u=$(printf "%s" "$f" | sed "s|%|%25|g" | sed "s|?|%3F|g" | sed "s|#|%23|g")
  firefox "jar:file://${u}!/index.html"
done
