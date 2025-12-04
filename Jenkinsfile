pipeline {
    agent any
    environment { IMAGE_NAME = "todo-app"; REPO_URL = "https://github.com/azza984/aza.git"; BRANCH="main" }
    stages {
        stage('Checkout') { steps { git branch: "${BRANCH}", url: "${REPO_URL}" } }
        stage('Install dependencies') { steps { sh 'npm ci --no-audit --no-fund' } }
        stage('Tests') { steps { sh 'npm test || true' } }
        stage('Build Docker') { steps { sh "docker build -t ${IMAGE_NAME} ." } }
    }
}
