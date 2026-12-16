# Linux Fundamentals Portfolio Project

## Overview
A personal portfolio website hosted on an AWS EC2 Ubuntu server using Docker and Nginx.

## Website Pages
- Home
- About
- Projects
- Contact

## Technologies
- Ubuntu Linux
- AWS EC2
- Docker
- Nginx
- HTML
- CSS
- Bash scripting
- Git

## Docker
The website is packaged into a Docker image named `mysite:1.0` and served through port 80.

## Automation
Three Bash scripts are included:
- deploy.sh
- healthcheck.sh
- backup.sh

Cron schedules the health check every five minutes and the website backup daily at 2:00 AM.

## Security
- UFW firewall enabled
- SSH root login disabled
- Password authentication disabled
- Automatic security updates enabled
- Lynis security audit performed
- Sensitive files excluded through .gitignore and .dockerignore

## Website
http://16.178.155.210
