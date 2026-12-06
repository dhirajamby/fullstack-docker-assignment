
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
