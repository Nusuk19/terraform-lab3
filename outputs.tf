output "instance_public_ip" {
  description = "Public IP address of the web server"
  value       = aws_instance.web.public_ip
}

output "instance_name" {
  description = "Name tag of the EC2 instance"
  value       = aws_instance.web.tags["Name"]
}

output "ami_image_name" {
  description = "Name of the AMI used to create the instance"
  value       = data.aws_ami.ubuntu_24_04.name
}

output "website_url" {
  description = "Full URL of the deployed web service"
  value       = "http://${aws_instance.web.public_ip}:${var.web_port}"
}
