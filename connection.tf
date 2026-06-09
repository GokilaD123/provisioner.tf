# Copy HTML file
resource "null_resource" "copy_file" {
  depends_on = [aws_instance.my_ec2]

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key =file("C:/Users/ELCOT/Downloads/terraform-key.pem")
    host        = aws_instance.my_ec2.public_ip
  }

  provisioner "file" {
    source      = "index.html"
    destination = "/home/ec2-user/index.html"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo dnf update -y",
      "sudo dnf install -y httpd",
      "sudo systemctl enable httpd",
      "sudo systemctl start httpd",
      "sudo mv /home/ec2-user/index.html /var/www/html/index.html"
    ]
  }
}