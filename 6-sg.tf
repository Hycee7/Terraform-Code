
# for web server only 
resource "aws_security_group" "sg1-tg" {
  name        = "sg1-tg"
  description = "Allow HTTP and SSH for sg1-tg"
  vpc_id      = aws_vpc.main-vpc.id

  tags = {
    Name = "sg1-tg-ingress"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http1" {
  security_group_id = aws_security_group.sg1-tg.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.sg1-tg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "egress" {
  security_group_id = aws_security_group.sg1-tg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

############################ SG for lb 
resource "aws_security_group" "lb-sg2" {
  name        = "lb-sg2"
  description = "Allow icmp for lb"
  vpc_id      = aws_vpc.main-vpc.id

  tags = {
    Name = "icmp-for-lb"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.lb-sg2.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 80
  ip_protocol = "tcp"
  to_port     = 80
}

resource "aws_vpc_security_group_egress_rule" "egress_for_http" {
  security_group_id = aws_security_group.lb-sg2.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}