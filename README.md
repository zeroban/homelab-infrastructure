\# Homelab Infrastructure



This repository is the source of truth for my homelab infrastructure.



\## Deployment Flow

1\. Changes are committed to `main`

2\. GitHub Actions connects to the server via SSH

3\. Docker Compose reconciles running services



\## Test Service

A simple test container is exposed on port 8787 to validate deployments.



