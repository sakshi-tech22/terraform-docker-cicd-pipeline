# Terraform + Docker + CI/CD Pipeline: Fully Automated Deployment

## Project Overview

This project demonstrates an automated application build and delivery workflow using Python Flask, Docker, GitHub Actions, Docker Hub, Terraform, and AWS.

The application is containerized using Docker. GitHub Actions automatically runs tests, builds the Docker image, and publishes it to Docker Hub after successful testing.

Terraform configuration is used to define AWS networking and EC2 infrastructure for application deployment.

**Note:** AWS deployment is currently pending because an AWS Organizations Service Control Policy (SCP) blocks the required EC2 read operations.

## Technologies Used

- **Programming:** Python, Flask
- **Testing:** Pytest
- **Containerization:** Docker
- **Version Control:** Git, GitHub
- **CI/CD:** GitHub Actions
- **Container Registry:** Docker Hub
- **Infrastructure as Code:** Terraform
- **Cloud:** AWS EC2, VPC, Subnets, Internet Gateway, Security Groups

## Project Architecture

```text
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
Terraform Infrastructure
   |
   v
AWS VPC and EC2
   |
   v
Docker Container Deployment
   |
   v
Flask Application
```

The GitHub Actions testing, Docker build, and image publishing stages are implemented and verified. AWS provisioning and deployment are pending.

## Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Returns application welcome message |
| `/health` | Returns application health status, hostname, and timestamp |

## Run Locally

Clone the repository:

```bash
git clone https://github.com/sakshi-tech22/terraform-docker-cicd-pipeline.git
cd terraform-docker-cicd-pipeline
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Run automated tests:

```bash
python -m pytest -v
```

Start the application:

```bash
python app/app.py
```

Open the application:

```text
http://127.0.0.1:5000/
```

Health check:

```text
http://127.0.0.1:5000/health
```

## Run with Docker

Build the Docker image:

```bash
docker build -t project-2-flask-app:1.0 .
```

Run the container:

```bash
docker run -d -p 5000:5000 --name project-2-container project-2-flask-app:1.0
```

Test the application:

```text
http://127.0.0.1:5000/
```

Stop the container:

```bash
docker stop project-2-container
```

Remove the container:

```bash
docker rm project-2-container
```

## CI/CD Pipeline

GitHub Actions automates the following workflow:

1. Checks out the GitHub repository.
2. Sets up Python 3.12.
3. Installs application dependencies.
4. Runs automated Pytest tests.
5. Builds the Docker image after successful tests.
6. Authenticates with Docker Hub using GitHub Secrets.
7. Publishes the Docker image to Docker Hub.

The pipeline runs tests on pushes and pull requests targeting the `main` branch. Docker image publishing runs on pushes to `main`, after successful tests.

### GitHub Actions Secrets

The following repository secrets are configured:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

### Published Docker Image

Docker Hub repository:

```text
sakshiitagi/project-2-flask-app
```

Image tags include:

- `latest`
- GitHub commit SHA

## Infrastructure as Code with Terraform

Terraform configuration is organized into reusable modules.

### Network Module

Defines:

- AWS VPC
- Public subnet
- Internet Gateway
- Public route table
- Route table association

### Compute Module

Defines:

- EC2 instance
- Application security group
- Docker installation and startup using EC2 user data
- Docker image download and application container startup

### Terraform Commands

Run these commands from the `terraform` directory:

Initialize Terraform:

```bash
terraform init
```

Format configuration:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Preview infrastructure changes:

```bash
terraform plan
```

**AWS deployment status:** Terraform initialization and validation succeeded. Terraform planning is currently blocked by an AWS Organizations SCP explicitly denying `ec2:DescribeImages` and `ec2:DescribeAvailabilityZones`. AWS Support has been contacted.

No AWS infrastructure has been deployed yet.

## Project Structure

```text
Project-2-Terraform-Docker-CI-CD-Pipeline/
│
├── app/
│   └── app.py
│
├── tests/
│   └── test_app.py
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   └── modules/
│       ├── network/
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   └── outputs.tf
│       │
│       └── compute/
│           ├── main.tf
│           ├── variables.tf
│           └── outputs.tf
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── Dockerfile
├── .dockerignore
├── .gitignore
├── requirements.txt
└── README.md
```

## Security Practices

- Docker Hub credentials are stored in GitHub Actions Secrets.
- Local environment files are excluded from Git.
- Terraform variable files containing configuration values are excluded from Git.
- Terraform state files and local provider directories are excluded from Git.
- SSH access is not exposed through the application security group.

## Project Status

- [x] Flask application developed.
- [x] Application health-check endpoint implemented.
- [x] Automated Python tests created and passed.
- [x] Dockerfile created.
- [x] Docker image built and tested locally.
- [x] GitHub repository created and integrated.
- [x] GitHub Actions CI/CD workflow implemented.
- [x] Automated testing through GitHub Actions verified.
- [x] Docker image publishing through GitHub Actions verified.
- [x] Docker image published to Docker Hub.
- [x] Terraform network module created.
- [x] Terraform compute module created.
- [x] Terraform initialization and validation completed.
- [x] Terraform configuration committed and pushed to GitHub.
- [ ] Resolve AWS Organizations SCP restriction.
- [ ] Successfully generate Terraform deployment plan.
- [ ] Provision AWS infrastructure.
- [ ] Deploy and verify the application on AWS EC2.
- [ ] Complete AWS end-to-end deployment validation.
- [ ] Configure remote Terraform state and state locking.
- [ ] Implement automated AWS deployment through CI/CD.

## Learning Outcomes

This project provides practical experience with:

- Building and testing a Python Flask application.
- Containerizing applications with Docker.
- Managing source code with Git and GitHub.
- Creating automated CI/CD workflows with GitHub Actions.
- Publishing Docker images to Docker Hub.
- Defining reusable AWS infrastructure modules with Terraform.
- Understanding cloud deployment workflows and troubleshooting access restrictions.
