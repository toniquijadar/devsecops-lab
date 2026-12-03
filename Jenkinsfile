pipeline {
    agent any
    stages {
        stage('1. Checkout Code') {
            steps { checkout scm }
        }
        stage('2. SAST (Análisis Estático con Semgrep)') {
            steps { sh 'semgrep --config auto app.py' }
        }
        stage('3. Policy as Code (Validación IaC con Conftest y Rego)') {
            steps {
                sh 'conftest test -p policies/ terraform/main.tf'
                sh 'conftest test -p policies/ k8s-insecure-deployment.yaml'
            }
        }
        stage('4. Build Container Image') {
            steps { sh 'docker build -t vulnerable-web-app:1 .' }
        }
        stage('5. SCA & Image Security Scan (Trivy)') {
            steps {
                sh 'mkdir -p reports'
                sh 'trivy image --no-progress vulnerable-web-app:1 > reports/image-scan.txt'
            }
        }
        stage('6. Deploy to Staging & DAST (OWASP ZAP)') {
            steps {
                sh 'docker network create devsecops-net || true'
                sh 'docker rm -f target-app-running || true'
                sh 'docker run -d --name target-app-running --net devsecops-net -p 5000:5000 vulnerable-web-app:1'
                sh 'docker run --rm --net devsecops-net -v $(pwd):/zap/wrk/:rw ghcr.io/zaproxy/zaproxy:stable zap-baseline.py -t http://target-app-running:5000/ -J reports/zap-report.json || true'
            }
        }
    }
}
