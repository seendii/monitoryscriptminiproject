#!/bin/bash

THRESHOLD=0

EMAIL="sandra.ramadas005@gmail.com"

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

CPU=${CPU%.*}

if [ "$CPU" -ge "$THRESHOLD" ]
then
    echo "CPU Usage is ${CPU}% on $(hostname)" | mail -s "CPU Alert" "$EMAIL"
fi
