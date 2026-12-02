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
                sh 'git branch -a && dir'
            }
        }
        
        stage('Build & Test') {
            steps {
                sh 'mvn -f HW12/pom.xml clean verify'
            }
        }
        
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t docker.io/%IMAGE_NAME%:%IMAGE_TAG% .'
            }
        }
        
        stage('Push to Docker') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh 'echo %DOCKER_PASS%| docker login -u %DOCKER_USER% --password-stdin'
                    sh 'docker push %IMAGE_NAME%:%IMAGE_TAG%'
                    sh 'docker logout'
                }
            }
        }
        
        stage('Deploy to K8s') {
            steps {
                withKubeConfig([credentialsId: 'k8s-kubeconfig']) {
                    
                     sh 'kubectl apply -f k8s/ -n jenkins'
                     sh 'kubectl set image deployment/webapp webapp=%IMAGE_NAME%:%IMAGE_TAG% -n jenkins'
                }
            }
        }
        
        stage('Deployment Verification') {
            steps {
                withKubeConfig([credentialsId: 'k8s-kubeconfig']) {
                 
                    sh 'kubectl rollout status deployment/webapp -n jenkins --timeout=120s'
                    sh 'kubectl get pods, service -n jenkins'
                
                }
            }
        }
    }
}
