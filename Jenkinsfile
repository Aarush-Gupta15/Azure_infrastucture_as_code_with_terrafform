pipeline {
    agent any
    parameters {
        choice(name: 'ENVIRONMENT', choices: ['dev', 'staging', 'prod'], description: 'Select environment to deploy')
        booleanParam(name: 'APPLY_CHANGES', defaultValue: false, description: 'Apply infrastructure changes?')
    }
    environment {
        AZURE_CREDENTIALS = credentials('azure-sp-credentials')
        ADMIN_PASSWORD = credentials('admin-password')
    }
    stages {
        stage('Azure Login') {
            steps {
                script {
                    sh '''
                    az login --service-principal -u $AZURE_CREDENTIALS_USR -p $AZURE_CREDENTIALS_PSW --tenant $AZURE_CREDENTIALS_TEN
                    '''
                }
            }
        }
        stage('Terraform Init') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh 'terraform init -upgrade'
                }
            }
        }
        stage('Terraform Plan') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh 'terraform plan -out=tfplan'
                }
            }
        }
        stage('Terraform Apply') {
            when {
                expression { params.APPLY_CHANGES }
            }
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh 'terraform apply -auto-approve tfplan'
                }
            }
        }
    }
}
