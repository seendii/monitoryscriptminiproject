#!/bin/bash

THRESHOLD=0
EMAIL="sandra.ramadas005@gmail.com"

MEM=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')

if [ "$MEM" -ge "$THRESHOLD" ]; then
    echo "Memory Usage is ${MEM}% on $(hostname)" | mail -s "Memory Alert" "$EMAIL"
fi
