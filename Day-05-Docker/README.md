# Day 5 - Docker and Container Security

## 1. What I learned

Today I learned Docker basics and how to run applications inside containers.

Docker helps us package an application and its required environment.

## 2. Practical work

- Installed Docker in Ubuntu (WSL).
- Tested Docker using hello-world.
- Created and used an Ubuntu container.
- Created a file inside the container and checked its persistence.
- Ran an Nginx container and accessed it using localhost.
- Created a simple Node.js HTTP application.

## 3. Docker application

I created a Node.js application that runs on port 3000.

I created a Dockerfile and built a Docker image for this application.

## 4. Multi-stage Docker build

I used two stages in my Dockerfile.

- Builder stage: prepares the application.
- Production stage: runs the application.

## 5. Container security

I applied these security settings:

- Non-root user
- Read-only root filesystem
- Dropped Linux capabilities
- No-new-privileges
- Temporary filesystem for /tmp

These settings help reduce unnecessary permissions.

## 6. Trivy scanning

I used Trivy to scan my Docker image.

The scan reported HIGH and CRITICAL vulnerabilities in Node.js ecosystem packages.

I checked the affected package versions, pulled the latest Node.js Alpine image, rebuilt the application and generated a new JSON scan report.

## 7. What I learned

- How Docker images and containers work.
- How to build and run a Node.js application using Docker.
- Why containers should not run as root.
- How container security settings improve protection.
- How Trivy identifies known vulnerabilities.

## 8. Day 5 status

Completed Docker basics, Node.js containerization, multi-stage build, container hardening and Trivy scanning.
