#!/bin/bash
set -e

cd "$HOME/linux-fundamentals-project"

sudo docker build -t mysite:1.0 .

sudo docker rm -f portfolio 2>/dev/null || true

sudo docker run -d --name portfolio --restart unless-stopped -p 80:80 mysite:1.0

"$HOME/linux-fundamentals-project/scripts/healthcheck.sh"
