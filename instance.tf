# Jenkins Server
resource "aws_instance" "jenkins" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t3.small"
  key_name               = "devops-key"
  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  tags = {
    Name = "Jenkins-Server"
  }
}

# Kubernetes Master
resource "aws_instance" "k8smaster" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t3.small"
  key_name               = "devops-key"
  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  tags = {
    Name = "K8s-Master"
  }
}

# Kubernetes Worker
resource "aws_instance" "k8sworker" {
  ami                    = "ami-0f5ee92e2d63afc18"
  instance_type          = "t3.small"
  key_name               = "devops-key"
  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  tags = {
    Name = "K8s-Worker"
  }
}
