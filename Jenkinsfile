pipeline {
    agent any

    environment {
        IMAGE_NAME = 'fastapi-crud-app'
        CONTAINER_NAME = 'fastapi-app'
    }

    stages {
        stage('Clone Repo') {
            steps {
                echo "Cloning repository..."
                // Jenkins clones the repo automatically
            }
        }
    
        stage('Build Docker Image') {
            steps {
                script {
                    sh 'docker build -t $IMAGE_NAME .'
                }
            }
        }

        stage('Stop Existing Container') {
            steps {
                script {
                    sh 'docker stop $CONTAINER_NAME || true'
                    sh 'docker rm $CONTAINER_NAME || true'
                }
            }
        }

        stage('Run New Container') {
            steps {
                script {
                    sh 'docker run -d -p 8000:8000 --name $CONTAINER_NAME $IMAGE_NAME'
                }
            }
        }
    }
}
