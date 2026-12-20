resource "aws_security_group" "open_ssh" {
  #checkov:skip=CKV2_AWS_5:Standalone security group for assignment
  name        = "open-ssh-sg"
  description = "Restricted SSH access from private CIDR"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
