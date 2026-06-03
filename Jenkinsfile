pipeline {
    agent any
    
    environment {
        AWS_ACCOUNT_ID  = '571155619200'
        AWS_REGION      = 'us-east-2'
        IMAGE_REPO_NAME = 'my-sample-app-repo'
        IMAGE_TAG       = "${env.BUILD_NUMBER}" 
    }
    
    stages {
        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }
        
        stage('Docker Build') {
            steps {
                echo 'Building Docker Image...'
                // Windows साठी 'sh' ऐवजी 'bat' वापरला आहे
                bat "docker build -t ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO_NAME}:${IMAGE_TAG} ."
            }
        }
        
        stage('ECR Login & Push') {
            steps {
                echo 'Logging into Amazon ECR and Pushing Image...'
                withAWS(credentials: 'AWS_CREDENTIALS', region: "${AWS_REGION}") {
                    script {
                        // Windows वर AWS ECR ला लॉगिन करण्यासाठी 'bat'
                        bat "aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
                        
                        // Image push करण्यासाठी 'bat'
                        bat "docker push ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO_NAME}:${IMAGE_TAG}"
                    }
                }
            }
        }
    }
}