#!/bin/bash

TOKENS=$(grep -oP '(?<=--)[a-zA-Z0-9-]+' design-system/tokens.css | sort | uniq)

for file in design-system/components/*.css
do
  echo "Checking $file"

  USED=$(grep -oP '(?<=var\(--)[a-zA-Z0-9-]+' "$file")

  for token in $USED
  do
    if ! echo "$TOKENS" | grep -q "^$token$"; then
      echo " Undefined token: --$token in $file"
    fi
  done
done