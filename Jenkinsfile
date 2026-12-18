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

        stage("Build image"){
            steps{
                script{
                    bat 'docker build -t rangam24/spring-app:1 .'
                }
            }
        }

        stage("push to hub"){
            steps{
            script{
                 withCredentials([string(credentialsId: 'docker-cred-id', variable: 'docker-cred')]) {
                bat 'docker login -u rangam24 -p ${docker-cred}'
                bat 'docker push rangam24/spring-app:1'
            }
}
            }
        }
    }

        post{
            always{
                emailext attachLog: true, body: '', mimeType: 'text/html', subject: 'first-jenkins-pipeline status', to: 'inforangam27@gmail.com'
            }
        }

}