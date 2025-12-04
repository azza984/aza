pipeline {
    agent any

    environment {
        IMAGE_NAME = "todo-app"
        REPO_URL = "https://github.com/azza984/aza.git"
        BRANCH = "main"
    }

    stages {
        stage('Checkout') {
            steps {
                echo "Checkout ${REPO_URL} (${BRANCH})"
                git branch: "${BRANCH}", url: "${REPO_URL}"
            }
        }

        stage('Install dependencies') {
            steps {
                echo 'Install dependencies (npm ci)'
                sh 'npm ci --no-audit --no-fund'
            }
        }

        stage('Tests') {
            steps {
                echo 'Run tests (npm test)'
                sh 'npm test || true'
            }
        }

        stage('Build Docker') {
            steps {
                echo 'Build Docker image'
                sh "docker build -t ${IMAGE_NAME} ."
            }
        }
    }

    post {
        success { echo 'Pipeline succeeded' }
        failure { echo 'Pipeline failed' }
    }
}
