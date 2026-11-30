Jenkinsfile (Declarative Pipeline)
pipeline {
    agent any

    environment {
        IMAGE_NAME = "docker.io/<dockerhub-username>/<application-name>"
        IMAGE_TAG  = "${env.BUILD_NUMBER}" // or "1.0"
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
        stage('Deploy') {
            steps {
                echo 'Deploying....'
            }
        }
    }
}
