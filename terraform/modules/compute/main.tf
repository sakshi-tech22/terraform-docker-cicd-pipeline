resource "aws_security_group" "app" {
  name        = "${var.project_name}-security-group"
  description = "Allow HTTP and restricted SSH access"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP application access"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP application access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-security-group"
  }
}

resource "aws_instance" "app" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.app.id]
  associate_public_ip_address = true

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    dnf update -y
    dnf install -y docker

    systemctl enable docker
    systemctl start docker

    docker pull ${var.docker_image}
    docker run -d --restart unless-stopped \
      -p 80:5000 \
      --name project-2-app \
      ${var.docker_image}
  EOF

  user_data_replace_on_change = true

  tags = {
    Name = "${var.project_name}-ec2"
  }
}
