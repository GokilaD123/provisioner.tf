resource "aws_instance" "my_ec2" {
  ami           = data.aws_ami.latest_amazon_linux.id
  instance_type = "t3.micro"

  key_name = "terraform-key"

  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
    Name = "Terraform-EC2"
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key =file("C:/Users/ELCOT/Downloads/terraform-key.pem")   
    host        = self.public_ip
  }
}