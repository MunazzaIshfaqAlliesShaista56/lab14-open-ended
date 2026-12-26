resource "aws_security_group" "techfest_sg" {
  name        = "techfest-sg"
  description = "Allow SSH from my IP only and HTTP from anywhere"
  vpc_id      = aws_vpc.techfest_vpc.id

  ingress {
    description = "SSH from Student IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP from Anywhere"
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

  tags = { Name = "techfest-sg", Project = "Lab15-TechFest" }
}
