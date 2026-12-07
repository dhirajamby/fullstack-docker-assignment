# Full Stack Application – AWS, Docker and Kubernetes

## Project Overview
A full-stack contact form application using Node.js, Express.js, Python Flask and Docker. The frontend communicates with the Flask backend to process user submissions.

## Technologies
- Node.js and Express.js
- Python and Flask
- Docker and Docker Compose
- AWS EC2, VPC, ECR, ECS and Fargate
- Terraform
- Amazon S3 and DynamoDB for Terraform remote state and locking
- Kubernetes and Minikube
- Jenkins
- Git and GitHub

## Application Architecture
User → Express.js Frontend → Flask Backend → Response

Frontend port: 3000
Backend port: 5000

## Project Structure
- `backend/` – Flask application and Dockerfile
- `frontend/` – Express application and Dockerfile
- `part1-terraform/` – Single EC2 deployment
- `part2-terraform/` – Separate EC2 deployment
- `part3-terraform/` – AWS ECS and ECR deployment
- `k8s/` – Kubernetes manifests
- `docker-compose.yml` – Local container deployment
- `Jenkinsfile.backend` – Jenkins pipeline
- `ecs-task-definition.json` – ECS task definition

## Local Docker Deployment
Start the application:

    sudo docker compose up -d --build
    sudo docker compose ps

Open http://localhost:3000

Stop the application:

    sudo docker compose down

## AWS Terraform Deployments

### Part 1 – Single EC2
Frontend and backend deployed on one EC2 instance.

    cd part1-terraform
    terraform init
    terraform validate
    terraform plan

### Part 2 – Separate EC2 Instances
Frontend and backend deployed on separate EC2 instances within a VPC.

    cd part2-terraform
    terraform init
    terraform validate
    terraform plan

### Part 3 – ECS and ECR
Containerised services deployed using AWS ECS, ECR, Fargate and an Application Load Balancer.

    cd part3-terraform
    terraform init
    terraform validate
    terraform plan

Run `terraform apply` only when you intend to create or modify AWS resources. AWS charges may apply.

## Terraform Remote State
Terraform state is stored in a shared S3 bucket, with DynamoDB used for state locking.

- Part 1: `part1/terraform.tfstate`
- Part 2: `part2/terraform.tfstate`
- Part 3: `part3/terraform.tfstate`

## Kubernetes Deployment

    minikube start
    kubectl apply -f k8s/
    kubectl get deployments
    kubectl get services

## GitHub Repository
https://github.com/dhirajamby/fullstack-docker-assignment

Webhook test – GitHub push to Jenkins

## Project Outcome
Completed deployment configurations for single EC2, separate EC2 instances and AWS ECS, along with local Docker, Kubernetes and Jenkins implementation.

Webhook test: GitHub push event verification.
Webhook test 2 at the bottom.
Webhook test.
Webhook test
Webhook test commit.
Jenkins Poll SCM trigger test - 8 December 2026
testing
GitHub webhook integration test
