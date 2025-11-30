

#key pair
resource "aws_key_pair" "my-ec2-key" {
    key_name = "terra-key-ec2"
    public_key = file("terra-key.pub")
}

#vpc
resource "aws_default_vpc" "my-ec2-vpc" {
}

#security group
resource "aws_security_group" "my-ec2-security" {
  name        = "my-ec2-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = aws_default_vpc.my-ec2-vpc.id

ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all ssh port to open"
}

ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"  
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all HTTP port to open"
}
ingress {
    from_port = 8080
    to_port = 8080
    protocol = "tcp"  
    cidr_blocks = ["0.0.0.0/0"]
    description = "to allows all HTTP port to open"
}
egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }


  tags = {
    Name = "my-ec2-sg"
  }
}


#ec2 instance
resource "aws_instance" "my-ec2-instance" {
    key_name = aws_key_pair.my-ec2-key.key_name
    security_groups = [aws_security_gsroup.my-ec2-security.name]
    instance_type = "t3.micro"
    ami = "ami-02d26659fd82cf299"
    root_block_device {
      volume_size = 10
      volume_type = "gp3"
    }
    tags = {
      name = "aws_first_ec2"
    }
  
}



