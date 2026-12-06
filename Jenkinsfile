
pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Verify Docker') {
            steps {
                sh 'docker --version'
                sh 'docker compose version'
            }
        }

        stage('Build Docker Images') {
            steps {
                sh 'docker compose build'
            }
        }

        stage('Docker Hub Login') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login \
                        -u "$DOCKER_USER" --password-stdin
                    '''
                }
            }
        }

        stage('Push Images to Docker Hub') {
            steps {
                sh '''
                    docker tag express-deployment-pipeline-backend:latest dhirajamby/fullstack-docker-pipeline-backend:latest

                    docker tag express-deployment-pipeline-frontend:latest dhirajamby/fullstack-docker-pipeline-frontend:latest

                    docker push dhirajamby/fullstack-docker-pipeline-backend:latest

                    docker push dhirajamby/fullstack-docker-pipeline-frontend:latest
                '''
            }
        }
    }

    post {
        success {
            echo 'Docker CI/CD pipeline completed successfully!'
        }
        failure {
            echo 'Docker CI/CD pipeline failed. Check console output.'
        }
    }
}
