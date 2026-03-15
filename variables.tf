variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Project name used for naming and tagging resources"
  type        = string
}

variable "student_surname" {
  description = "Student surname in Latin letters"
  type        = string
}

variable "student_name" {
  description = "Student first name in Latin letters"
  type        = string
}

variable "variant_num" {
  description = "Lab variant number (two digits)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet_a_cidr" {
  description = "CIDR block for Subnet A (eu-central-1a)"
  type        = string
}

variable "subnet_b_cidr" {
  description = "CIDR block for Subnet B (eu-central-1b)"
  type        = string
}

variable "web_port" {
  description = "TCP port for the Apache web server"
  type        = number
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Name of the existing AWS Key Pair for SSH access"
  type        = string
}

variable "apache_server_name" {
  description = "Apache VirtualHost ServerName"
  type        = string
}

variable "apache_doc_root" {
  description = "Apache DocumentRoot path"
  type        = string
}
