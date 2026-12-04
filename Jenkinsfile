pipeline {
    agent any

    stages {
        stage('Start Pipeline') {
            steps {
                echo 'Starting CloudGuard CI/CD Pipeline'
            }
        }

        stage('Verify Source Code') {
            steps {
                echo 'Checking CloudGuard repository'
                bat 'dir'
            }
        }

        stage('Pipeline Completed') {
            steps {
                echo 'CloudGuard pipeline executed successfully!'
            }
        }
    }

    post {
        success {
            echo 'Build completed successfully.'
        }
        failure {
            echo 'Build failed. Please check the console output.'
        }
    }
}
