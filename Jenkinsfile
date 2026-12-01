Jenkinsfile (Declarative Pipeline)
pipeline {
    agent any

    environment {
        IMAGE_NAME = "docker.io/takenpanther292/webapp"
        IMAGE_TAG  = "${env.BUILD_NUMBER}"
        DOCKER_HUB = credentials('')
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
