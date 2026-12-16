#!/bin/bash

URL="http://localhost/health.txt"
LOG="$HOME/linux-fundamentals-project/scripts/healthcheck.log"

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
DATE=$(date '+%Y-%m-%d %H:%M:%S')

if [ "$STATUS" = "200" ]; then
    echo "$DATE - Website healthy - HTTP $STATUS" | tee -a "$LOG"
    exit 0
else
    echo "$DATE - Website check failed - HTTP $STATUS" | tee -a "$LOG"
    exit 1
fi
