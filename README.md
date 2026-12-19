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
## Project Structure

linux-fundamentals-project/
├── Dockerfile
├── README.md
├── .gitignore
├── .dockerignore
├── site/
│   ├── index.html
│   ├── about.html
│   ├── projects.html
│   ├── contact.html
│   ├── health.txt
│   ├── style.css
│   └── images/
└── scripts/
    ├── deploy.sh
    ├── healthcheck.sh
    └── backup.sh

## Deployment

The application runs inside an Nginx Alpine Docker container.
Port 80 is published to make the website accessible through the EC2 public IP.
## Deployment Instructions

1. Connect to the Ubuntu EC2 instance.
2. Navigate to the project directory.
3. Run the deployment script:

   ./scripts/deploy.sh

4. Open the EC2 public IP in a web browser.
5. Verify that the website is accessible.
## System Requirements

- AWS EC2 Ubuntu Server
- Docker Engine
- Nginx Alpine image
- Git
- Bash shell
- Internet connection

## Network Configuration

- SSH: TCP port 22
- HTTP: TCP port 80
## Security Measures

- UFW firewall configured to restrict incoming traffic.
- SSH root login disabled.
- SSH password authentication disabled.
- Public-key authentication enabled.
- Automatic security updates configured.
- Docker container configured with automatic restart.
- Lynis security audit performed.
- Git ignore rules configured to prevent accidental upload of sensitive files.
