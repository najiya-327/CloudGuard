```groovy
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
                bat 'dir'
            }
        }

        stage('Terraform Format Check') {
            steps {
                bat '"C:\\Users\\Lenovo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\Hashicorp.Terraform_Microsoft.Winget.Source_8wekyb3d8bbwe\\terraform.exe" fmt -check -recursive Terraform'
            }
        }

        stage('Terraform Initialization') {
            steps {
                dir('Terraform') {
                    bat '"C:\\Users\\Lenovo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\Hashicorp.Terraform_Microsoft.Winget.Source_8wekyb3d8bbwe\\terraform.exe" init -backend=false'
                }
            }
        }

        stage('Terraform Validation') {
            steps {
                dir('Terraform') {
                    bat '"C:\\Users\\Lenovo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\Hashicorp.Terraform_Microsoft.Winget.Source_8wekyb3d8bbwe\\terraform.exe" validate'
                }
            }
        }

        stage('TFLint Initialization') {
            steps {
                dir('Terraform') {
                    bat '"C:\\Users\\Lenovo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\TerraformLinters.tflint_Microsoft.Winget.Source_8wekyb3d8bbwe\\tflint.exe" --init'
                }
            }
        }

        stage('TFLint Code Analysis') {
            steps {
                dir('Terraform') {
                    bat '"C:\\Users\\Lenovo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\TerraformLinters.tflint_Microsoft.Winget.Source_8wekyb3d8bbwe\\tflint.exe"'
                }
            }
        }

        stage('Checkov Security Scan') {
            steps {
                bat '"C:\\Users\\Lenovo\\AppData\\Local\\Programs\\Python\\Python312\\python.exe" "C:\\Users\\Lenovo\\AppData\\Local\\Programs\\Python\\Python312\\Scripts\\checkov" -d Terraform --framework terraform'
            }
        }
    }

    post {
        success {
            echo 'CloudGuard pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the console output.'
        }
    }
}
```