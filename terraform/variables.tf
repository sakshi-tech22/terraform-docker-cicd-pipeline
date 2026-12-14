variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "project-2"
}

variable "vpc_cidr" {
  description = "VPC network range"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet network range"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "docker_image" {
  description = "Public Docker Hub image"
  type        = string
  default     = "sakshiitagi/project-2-flask-app:latest"
}
