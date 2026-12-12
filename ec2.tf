resource "aws_instance" "web-1" {
  ami                         = "ami-0956c0e8f810294ef" # Amazon Linux 2023, ap-southeast-2
  instance_type               = "t3.micro"
  key_name                    = "my_laptop" # must exist in ap-southeast-2, or remove this line
  subnet_id                   = aws_subnet.subnet1-public.id
  vpc_security_group_ids      = [aws_security_group.allow_all.id]
  associate_public_ip_address = true

  tags = {
    Name       = "Server-1"
    Env        = "Prod"
    Owner      = "local-admin"
    CostCenter = "ABCD"
  }
}
