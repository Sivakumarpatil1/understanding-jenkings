clear
sudo apt update && sudo apt upgrade -y
sudo apt install openjdk-17-jdk -y
java -version
wget https://archive.apache.org/dist/maven/maven-3/3.8.9/binaries/apache-maven-3.8.9-bin.tar.gz
tar -xvzf apache-maven-3.8.9-bin.tar.gz
sudo mv apache-maven-3.8.9 /opt/maven
sudo tee /etc/profile.d/maven.sh <<EOF
export M2_HOME=/opt/maven
export MAVEN_HOME=/opt/maven
export PATH=\$PATH:/opt/maven/bin
EOF

sudo chmod +x /etc/profile.d/maven.sh
source /etc/profile.d/maven.sh
mvn -version
sudo apt install git -y
curl -fsSL https://pkg.jenkins.io/debian/jenkins.io-2023.key | sudo tee   /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc]   https://pkg.jenkins.io/debian binary/ | sudo tee   /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt install jenkins -y
sudo systemct1 status jenkins
sudo systemctl start jenkins
sudo apt install jenkins -y
sudo apt update
sudo apt install jenkins -y
sudo systemctl start jenkins
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
