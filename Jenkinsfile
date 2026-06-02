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
                // Jenkins credentials manager varun keys secure paddhatine ghene
                withCredentials([string(credentialsId: 'AWS_ACCESS_KEY_ID', variable: 'AWS_ACCESS_KEY'),
                                 string(credentialsId: 'AWS_SECRET_ACCESS_KEY', variable: 'AWS_SECRET_KEY')]) {
                    
                    // AWS CLI configure karne temporarily for login
                    sh "export AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY} && export AWS_SECRET_ACCESS_KEY=${AWS_SECRET_KEY} && aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
                    
                    // Image push karne
                    sh "export AWS_ACCESS_KEY_ID=${AWS_ACCESS_KEY} && export AWS_SECRET_ACCESS_KEY=${AWS_SECRET_KEY} && docker push ${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${IMAGE_REPO_NAME}:${IMAGE_TAG}"
                }
            }
        }
    }
}