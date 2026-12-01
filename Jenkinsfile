Jenkinsfile (Declarative Pipeline)
pipeline {
    agent any

    environment {
        IMAGE_NAME = "docker.io/takenpanther292/webapp"
        IMAGE_TAG  = "${env.BUILD_NUMBER}"
    }
    stages {
        stage('Build & Test') {
            steps {
                sh 'mv clean verify'
            }
        }
        stage('Build Docker Image') {
            steps {
                bat "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
            }
        }
        stage('Push to Docker') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    bat 'echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin'
                    bat 'docker push ${IMAGE_NAME}:${IMAGE_TAG}'
                    bat 'docker logout'
                }
            }
        }
        
    }
}
