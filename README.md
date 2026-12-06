
# Full Stack Application – Docker & Kubernetes Deployment

## 1. Project Overview

This project demonstrates the development and containerization of a full-stack web application using Node.js, Express.js, Python Flask, Docker and Docker Compose.

The application provides a contact form through which users can submit their name, email address and message. The frontend communicates with the Flask backend to process submitted data.

## 2. Technologies Used

| Technology | Purpose |
|---|---|
| Node.js | JavaScript runtime |
| Express.js | Frontend web server |
| Python Flask | Backend API |
| Docker | Application containerization |
| Docker Compose | Multi-container orchestration |
| Docker Hub | Container image repository |
| AWS ECS | Container deployment configuration |
| AWS ECR | Container image registry |
| Kubernetes | Container orchestration |
| Git & GitHub | Version control and source code management |

## 3. Project Architecture

The application follows a frontend-backend architecture.

User → Express.js Frontend → Flask Backend → Response to Frontend

Docker Compose manages the frontend and backend containers.

## 4. Project Structure

```text
fullstack-docker-assignment/
│
├── backend/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
│
├── frontend/
│   ├── index.html
│   ├── server.js
│   ├── package.json
│   └── Dockerfile
│
├── k8s/
│   ├── flask-deployment.yaml
│   ├── flask-service.yaml
│   ├── frontend-deployment.yaml
│   └── frontend-service.yaml
│
├── ecs-task-definition.json
├── docker-compose.yml
├── .gitignore
└── README.md
```

## 5. Run Using Docker Compose

Prerequisites:
- Docker installed
- Docker Compose available

Execute:

```bash
docker compose up --build -d
```

Check running containers:

```bash
docker ps
```

Access the frontend through the configured application port in your browser.

Stop the application:

```bash
docker compose down
```

## 6. AWS ECS Deployment Configuration

The project includes an ECS task definition JSON file.

It provides a configuration for deploying the frontend and backend containers through Amazon Elastic Container Service (ECS).

Amazon Elastic Container Registry (ECR) can be used to store the Docker images.

## 7. Kubernetes Deployment Configuration

The `k8s` directory contains Kubernetes deployment and service manifests for:

- Flask backend
- Frontend application

These YAML files define the deployment and service configurations required for Kubernetes.

## 8. Version Control

The source code and deployment configurations are maintained in GitHub.

Repository:
https://github.com/dhirajamby/fullstack-docker-assignment

## 9. Project Outcome

Successfully developed a full-stack application and prepared containerization and deployment configurations using Docker, Docker Compose, AWS ECS and Kubernetes.

This project demonstrates practical understanding of full-stack application deployment and container orchestration.
## 5. Docker Deployment

The application is containerized using Docker.

Docker Compose is used to manage the frontend and backend containers.

### Build and Run

docker-compose up --build

### Stop Containers

docker-compose down

## 6. AWS ECS Deployment

The application includes an ECS task definition.

AWS ECR is used to store Docker images.

AWS ECS is used to deploy and manage application containers.

## 7. Kubernetes Deployment

Kubernetes YAML configuration files are included in the k8s folder.

The configuration includes:

- Flask Backend Deployment
- Flask Backend Service
- Frontend Deployment
- Frontend Service

## 8. Version Control

Git is used for version control.

GitHub repository:
https://github.com/dhirajamby/fullstack-docker-assignment
## 9. Docker Hub Repositories

The Docker images are published on Docker Hub.

### Backend Image
Repository: dhirajamby/fullstack-backend
Tag: v1
Docker Hub: https://hub.docker.com/r/dhirajamby/fullstack-backend

### Frontend Image
Repository: dhirajamby/fullstack-frontend
Tag: v1
Docker Hub: https://hub.docker.com/r/dhirajamby/fullstack-frontend
