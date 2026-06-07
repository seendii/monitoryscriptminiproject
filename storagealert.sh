#!/bin/bash

THRESHOLD=0
EMAIL="sandra.ramadas005@gmail.com"

DISK=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$DISK" -ge "$THRESHOLD" ]; then
    echo "Disk Usage is ${DISK}% on $(hostname)" | mail -s "Disk Alert" "$EMAIL"
fi
