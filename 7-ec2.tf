resource "aws_instance" "web_server" {
  ami           = "ami-0049e4b5ba14b6d36"
  instance_type = "t3.micro"
  # key_name = 
  vpc_security_group_ids      = [aws_security_group.lb-sg2.id, aws_security_group.sg1-tg.id]
  subnet_id                   = aws_subnet.public-us-east-2a.id
  associate_public_ip_address = true

  user_data = file("user_data.sh")

  tags = {
    Name = "web-server"
  }
}