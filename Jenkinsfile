pipeline{
    agent any
    tools{
        maven "maven"
    }
    stages{
        stage("code checkout"){
            steps{
                checkout scmGit(branches: [[name: '*/main']], extensions: [], userRemoteConfigs: [[url: 'https://github.com/NareshRangam/codepipeline-ebs.git']])
            }
        }

        stage("build process"){
            steps{
                script{
                    bat 'mvn clean install'
                }
            }
        }

        stage("deploy to container"){
            steps{
            deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'ss', path: '', url: 'http://localhost:8585/')], contextPath: 'spring-app', war: '**/*.war'
            }
        }
    }

        post{
            always{
                emailext attachLog: true, body: '', mimeType: 'text/html', subject: 'first-jenkins-pipeline status', to: 'inforangam27@gmail.com'
            }
        }

}