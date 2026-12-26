data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "backend" {
  count                  = var.backend_count
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[count.index % 2].id
  vpc_security_group_ids = [aws_security_group.techfest_sg.id]
  key_name               = var.key_name
  tags = { Name = "techfest-backend-${count.index + 1}", Role = "Backend" }
}

resource "aws_instance" "frontend_lb" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public[0].id
  vpc_security_group_ids = [aws_security_group.techfest_sg.id]
  key_name               = var.key_name
  tags = { Name = "techfest-frontend-lb", Role = "LoadBalancer" }
}
