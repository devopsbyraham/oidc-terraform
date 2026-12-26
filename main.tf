provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "one" {
  ami                    = "ami-0960c2f9139091f16"
  instance_type          = "t3.micro"
  key_name               = "amq"
  vpc_security_group_ids = ["sg-01b2f813db68cb402"]
  user_data              = file("apache.sh")
  tags = {
    Name = " rahaminstance"
  }
}

output "instance_public_ip" {
  value = aws_instance.one.public_ip
}
