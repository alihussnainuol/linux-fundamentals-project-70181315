# Portfolio Website on AWS - Linux Fundamentals Project

Personal portfolio of Ali Hussnain (BSRAI), served by nginx in a Docker container on an AWS EC2 Ubuntu server, hardened and automated with Bash and cron.

## Build and run
    docker build -t mysite:1.0 .
    docker run -d --name portfolio --restart unless-stopped -p 80:80 mysite:1.0
    curl -I http://localhost

## Deploy on EC2
    git clone https://github.com/alihussnainuol/linux-fundamentals-project-70181315.git
    cd linux-fundamentals-project-70181315
    ./scripts/deploy.sh

## Scripts
- scripts/deploy.sh: builds the image, replaces the container, runs the health check
- scripts/healthcheck.sh: checks /health.txt returns 200, logs the result
- scripts/backup.sh: timestamped tar.gz in ~/backups, keeps the last 3
- cron: healthcheck every 5 minutes, backup daily at 02:00

## Hardening measures
1. System updated, unattended-upgrades enabled
2. SSH: PermitRootLogin no, PasswordAuthentication no, MaxAuthTries 3
3. UFW: default deny incoming, allow only SSH (22) and HTTP (80)
4. Only ports 22 and 80 exposed; Docker publishes only port 80
5. Unneeded services reviewed
6. Login monitoring with grep, awk, sort and uniq over the auth logs
7. Least privilege: key 400, scripts 750, no secrets in repo or image
8. Lynis audit run (hardening index 65), SSH fix applied
