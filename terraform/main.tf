resource "aws_security_group" "open_ssh" {
  #checkov:skip=CKV2_AWS_5:Standalone security group for assignment
  name        = "open-ssh-sg"
  description = "SSH access (insecure test)"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Outbound traffic to private CIDR"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
