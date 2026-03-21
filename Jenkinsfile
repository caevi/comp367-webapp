pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'caevi/comp367-webapp'
        JAVA_HOME = 'C:\\Program Files\\Microsoft\\jdk-11.0.16.101-hotspot'
        PATH = "${env.PATH};${JAVA_HOME}\\bin"
    }

    stages {
        stage('Build Maven Project') {
            steps {
                bat 'echo JAVA_HOME=%JAVA_HOME%'
                bat 'java -version'
                bat 'mvn clean package'
            }
        }

        stage('Docker Login') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USERNAME',
                    passwordVariable: 'DOCKER_PASSWORD'
                )]) {
                    bat 'echo %DOCKER_PASSWORD% | docker login -u %DOCKER_USERNAME% --password-stdin'
                }
            }
        }

        stage('Docker Build') {
            steps {
                bat 'docker build -t %DOCKER_IMAGE%:latest .'
            }
        }

        stage('Docker Push') {
            steps {
                bat 'docker push %DOCKER_IMAGE%:latest'
            }
        }
    }
}