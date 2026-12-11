
# Terraform + Docker + CI/CD Pipeline: Fully Automated Deployment

## Project Overview

This project demonstrates an automated application deployment workflow using Python Flask, Docker, GitHub Actions, Terraform, and AWS.

The goal is to automate application testing, Docker image creation, image publishing, and cloud infrastructure deployment.

## Technologies Used

- Python and Flask
- Pytest
- Docker
- Git and GitHub
- GitHub Actions
- Docker Hub
- Terraform
- AWS EC2, VPC, Security Groups

## Project Architecture

Developer
   |
   v
GitHub Repository
   |
   v
GitHub Actions CI/CD
   |
   v
Run Automated Tests
   |
   v
Build Docker Image
   |
   v
Push Image to Docker Hub
   |
   v
AWS EC2 Deployment (planned)

## Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Application welcome message |
| `/health` | Application health status |

## Run Locally

Install dependencies:

```bash
pip install -r requirements.txt
```

Run tests:

```bash
python -m pytest -v
```

Start the application:

```bash
python app/app.py
```

Open:

http://127.0.0.1:5000/

## Run with Docker

Build image:

```bash
docker build -t project-2-flask-app:1.0 .
```

Run container:

```bash
docker run -d -p 5000:5000 --name project-2-container project-2-flask-app:1.0
```

Stop container:

```bash
docker stop project-2-container
```

Remove container:

```bash
docker rm project-2-container
```

## CI/CD Workflow

The GitHub Actions workflow:

1. Checks out the repository.
2. Sets up Python.
3. Installs application dependencies.
4. Runs automated tests.
5. Builds the Docker image after successful tests.
6. Publishes the image to Docker Hub.

Docker Hub credentials are stored as GitHub Actions secrets.

Required secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

## Infrastructure as Code

Terraform will be used to provision AWS infrastructure, including networking, security groups, and EC2 resources.

## Project Status

- [x] Flask application created.
- [x] Health-check endpoint implemented.
- [x] Automated tests created and passed locally.
- [x] Docker image built successfully.
- [x] Docker container tested locally.
- [x] GitHub Actions workflow created.
- [x] Project documentation created.
- [ ] GitHub repository integration.
- [ ] Docker Hub publishing through GitHub Actions.
- [ ] Terraform infrastructure.
- [ ] AWS deployment and end-to-end validation.

## Security

- Credentials are stored in GitHub Secrets.
- Local environment files are excluded from Git.
- Terraform state files are excluded from Git.
