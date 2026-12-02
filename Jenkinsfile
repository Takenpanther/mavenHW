// Jenkinsfile (Declarative Pipeline)
pipeline {
    agent any

    tools {
        maven 'MAVEN_HOME'
    }
    environment {
        IMAGE_NAME = "takenpanther292/webapp"
        IMAGE_TAG  = "${env.BUILD_NUMBER}"
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
                bat 'git branch -a && dir'
            }
        }
        
        stage('Build & Test') {
            steps {
                bat 'mvn -f HW12/pom.xml clean verify'
            }
        }
        
        stage('Build Docker Image') {
            steps {
                bat 'docker build -t docker.io/%IMAGE_NAME%:%IMAGE_TAG% .'
            }
        }
        
        stage('Push to Docker') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    bat 'echo %DOCKER_PASS%| docker login -u %DOCKER_USER% --password-stdin'
                    bat 'docker push %IMAGE_NAME%:%IMAGE_TAG%'
                    bat 'docker logout'
                }
            }
        }
        
        stage('Deploy to K8s') {
            steps {
                withKubeConfig([credentialsId: 'k8s-kubeconfig']) {
                    
                     bat 'kubectl apply -f k8s/ -n jenkins'
                     bat 'kubectl set image deployment/java-web-app java-web-app=%IMAGE_NAME%:%IMAGE_TAG% -n jenkins'
                }
            }
        }
        
        stage('Deployment Verification') {
            steps {
                withKubeConfig([credentialsId: 'k8s-kubeconfig']) {
                 
                    bat 'kubectl rollout status deployment/webapp -n jenkins --timeout=120s'
                    bat 'kubectl get pods -n jenkins'
                    bat 'kubectl get service -n jenkins'
                
                }
            }
        }
    }
}
