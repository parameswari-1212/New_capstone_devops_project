output "jenkins_ip" {

  value = aws_instance.jenkins.public_ip

}

output "master_ip" {

  value = aws_instance.k8smaster.public_ip

}

output "worker_ip" {

  value = aws_instance.k8sworker.public_ip

}
