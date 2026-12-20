resource "aws_security_group" "open_ssh" {
  name        = "open-ssh-sg"
  description = "Restricted SSH access"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
