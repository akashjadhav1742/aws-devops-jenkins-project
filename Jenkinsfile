pipeline {
    agent any
    
    environment {
        AWS_ACCOUNT_ID  = '571155619200'
        AWS_REGION      = 'us-east-2'
        IMAGE_REPO_NAME = 'my-sample-app-repo'
        IMAGE_TAG       = "${env.BUILD_NUMBER}" // Pratek build la navin number (1, 2, 3...) bhetel tag mhunun
    }
    
    stages {
        stage('Checkout Code') {
            steps {
                // GitHub varun latest code pull karne
                checkout scm
            }
        }
        
        stage('Docker Build') {
            steps {
                echo 'Building Docker Image...'
                sh "docker build -t ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO_NAME}:${IMAGE_TAG} ."
            }
        }
        
        stage('ECR Login & Push') {
            steps {
                echo 'Logging into Amazon ECR and Pushing Image...'
                // Aapan banvlele direct 'AWS_CREDENTIALS' ithe loop karu, single line madhe secure login hoil
                withAWS(credentials: 'AWS_CREDENTIALS', region: "${AWS_REGION}") {
                    script {
                        // AWS ECR Login
                        sh "aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
                        
                        // Image push karne
                        sh "docker push ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO_NAME}:${IMAGE_TAG}"
                    }
                }
            }
        }
    }
}