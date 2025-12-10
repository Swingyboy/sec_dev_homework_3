provider "aws" {
  region = var.aws_region
}

# Security Group for ALB (public entry point)
resource "aws_security_group" "alb_sg" {
  name        = "user-api-alb-sg"
  description = "Allow HTTPS traffic to ALB"

  ingress {
    description = "Allow HTTPS from the internet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # OK for ALB, not for EC2
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "user-api-alb-sg"
  }
}

# Security Group for EC2 / ECS / EKS nodes (private backend)
resource "aws_security_group" "user_api" {
  name        = "user-api-backend-sg"
  description = "Allow HTTPS only from ALB"

  ingress {
    description     = "Allow only ALB to reach API service"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "user-api-backend-sg"
  }
}
