pipeline {
    agent any

    stages {
        stage('Checkout SCM') {
            steps {
                git 'https://github.com/azza984/aza.git'
            }
        }

        stage('Install dependencies') {
            steps {
                bat 'npm install'
            }
        }

        stage('Tests') {
            steps {
                 // Exécute npm test mais continue même si ça échoue
        bat """
        npm test
        if %ERRORLEVEL% NEQ 0 echo Tests failed, but pipeline continues
        """
            }
        }

        stage('Build Docker') {
            steps {
                bat 'docker build -t todo-app .'
            }
        }
    }
}

