# Terraform + Docker + CI/CD Pipeline: Fully Automated Deployment

![CI/CD](https://github.com/sakshi-tech22/terraform-docker-cicd-pipeline/actions/workflows/ci-cd.yml/badge.svg)

## Project Overview

A Python Flask application that is tested, containerized, published and deployed to AWS automatically, using Docker, GitHub Actions, Docker Hub and Terraform.

- **GitHub Actions** runs the tests, builds the Docker image and pushes it to Docker Hub on every push to `main`.
- **Terraform** builds the AWS infrastructure (VPC, subnet, internet gateway, route table, security group, EC2) using two reusable modules.
- The EC2 instance installs Docker on boot, pulls the image from Docker Hub and runs it.

The project was deployed to AWS and tested end to end, then destroyed with `terraform destroy` to avoid cost.

## Technologies Used

- **Programming:** Python, Flask, Gunicorn
- **Testing:** Pytest
- **Containerization:** Docker
- **CI/CD:** GitHub Actions
- **Container Registry:** Docker Hub
- **Infrastructure as Code:** Terraform (modules)
- **Cloud:** AWS EC2, VPC, Subnet, Internet Gateway, Route Table, Security Group

## Architecture

```mermaid
flowchart LR
    Dev[Developer] -->|git push| GH[GitHub]
    GH --> CI[GitHub Actions]
    CI --> T[Run tests]
    T --> B[Build Docker image]
    B --> DH[(Docker Hub)]
    TF[Terraform] -->|creates| AWS
    subgraph AWS [AWS ap-southeast-2]
        VPC[VPC + public subnet + IGW] --> EC2[EC2 instance]
        EC2 --> C[Docker container: Flask app]
    end
    DH -->|docker pull| EC2
    User[User browser] -->|HTTP port 80| EC2
```

## AWS Deployment and Testing

The infrastructure was created with `terraform apply` (7 resources) in the AWS Sydney region (`ap-southeast-2`).

| Check | Result |
|---|---|
| `terraform plan` | 7 resources to add |
| `terraform apply` | Succeeded |
| EC2 instance (t3.micro) | Running |
| `GET /` on the public IP | `{"message":"Welcome to Project 2!","project":"Terraform Docker CI/CD Pipeline","status":"running"}` |
| `GET /health` on the public IP | `{"hostname":"...","status":"healthy",...}` |
| `terraform destroy` | Completed, so no resources are left running |

### Screenshots

**Home page served from AWS EC2**

![Home page](aws-homepage.png)

**Health check endpoint**

![Health check](aws-health.png)

**EC2 instance created by Terraform**

![EC2 instance](aws-ec2-instance.png)

**GitHub Actions pipeline (tests, then Docker build and push)**

![GitHub Actions](github-actions.png)

**Image published on Docker Hub**

![Docker Hub](dockerhub-tags.png)

## Application Endpoints

| Endpoint | Purpose |
|---|---|
| `/` | Returns the application welcome message |
| `/health` | Returns health status, container hostname and timestamp |

## Run Locally

```bash
git clone https://github.com/sakshi-tech22/terraform-docker-cicd-pipeline.git
cd terraform-docker-cicd-pipeline
pip install -r requirements.txt
python -m pytest -v
python app/app.py
```

Open `http://127.0.0.1:5000/` and `http://127.0.0.1:5000/health`.

## Run with Docker

```bash
docker build -t project-2-flask-app:1.0 .
docker run -d -p 5000:5000 --name project-2-container project-2-flask-app:1.0
```

Stop and remove it:

```bash
docker stop project-2-container
docker rm project-2-container
```

## CI/CD Pipeline

On every push to `main`, GitHub Actions:

1. Checks out the code and sets up Python 3.12.
2. Installs dependencies and runs the Pytest tests.
3. Builds the Docker image (only if the tests pass).
4. Logs in to Docker Hub using GitHub Secrets.
5. Pushes the image with two tags: `latest` and the commit SHA.

Required repository secrets: `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN`.

Docker Hub image: `sakshiitagi/project-2-flask-app`

## Infrastructure as Code with Terraform

**Network module:** VPC, public subnet, Internet Gateway, public route table and association.

**Compute module:** security group, EC2 instance, and a user-data script that installs Docker, pulls the image from Docker Hub and runs it on port 80.

Run these commands from the `terraform` folder:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform destroy
```

The AWS region is `ap-southeast-2` (Sydney). It is set in `terraform/variables.tf`.

## Project Structure

```text
terraform-docker-cicd-pipeline/
├── app/
│   └── app.py
├── tests/
│   └── test_app.py
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   └── modules/
│       ├── network/
│       └── compute/
├── .github/workflows/ci-cd.yml
├── Dockerfile
├── requirements.txt
└── README.md
```

## Security Notes

- Docker Hub credentials are stored in GitHub Actions Secrets, never in the code.
- Terraform state files and local provider folders are excluded from Git.
- SSH (port 22) is not opened. Only HTTP ports 80 and 5000 are open, for this demo.
- The EC2 instance requires IMDSv2.

## Project Status

- [x] Flask app, health endpoint and automated tests
- [x] Dockerfile, built and tested locally
- [x] GitHub Actions: test, build and push to Docker Hub
- [x] Terraform network and compute modules
- [x] Deployed to AWS EC2 with Terraform and verified in the browser
- [x] Infrastructure destroyed after testing

## Future Improvements

- Remote Terraform state in S3 with state locking
- Automatic deployment to AWS from the CI/CD pipeline
- Close port 5000 and keep only port 80
- HTTPS with a load balancer and domain name
- Monitoring and alarms with CloudWatch

## Learning Outcomes

- Building and testing a Flask application
- Containerizing an app with Docker
- Creating CI/CD workflows with GitHub Actions
- Publishing images to Docker Hub
- Writing reusable Terraform modules for AWS
- Deploying and troubleshooting a real AWS environment, including a region restriction
