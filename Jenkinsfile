/*pipeline {
    agent any
    stages {

        
        stage('Checkout') {
            steps {
                echo 'Source code ready'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat 'docker build -t demo-app .'
            }
        }

        stage('Trivy Security Scan') {
            steps {
                bat 'trivy image --format json -o trivy-report.json demo-app'
                bat 'trivy image --severity HIGH,CRITICAL --exit-code 1 demo-app'
            }
        }

        stage('Run Container') {
            steps {
                bat 'docker run -d -p 3000:3000 --name demo-container demo-app'
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'trivy-report.json',
                             allowEmptyArchive: true
        }
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check Trivy security report.'
        }
    }
}
*/

pipeline{
    agent any
    stages{
        stage('Build'){
            steps{
                echo 'Building the application...'
                bat 'docker build -t demo-app .'
            }
        }
        stage('Run'){
            steps{
                bat 'docker run -d -p 3000:3000 --name demo-container demo-app'
                echo 'Running the application...'
            }
        }
    }
}