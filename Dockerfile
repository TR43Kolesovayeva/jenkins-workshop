FROM jenkins/jenkins:2.573

ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"

ENV CASC_JENKINS_CONFIG="/usr/share/jenkins/ref/jcasc.yaml"

COPY jcasc/plugins.txt /usr/share/jenkins/ref/plugins.txt

RUN jenkins-plugin-cli -f /usr/share/jenkins/ref/plugins.txt

COPY jcasc/jcasc.yaml /usr/share/jenkins/ref/jcasc.yaml