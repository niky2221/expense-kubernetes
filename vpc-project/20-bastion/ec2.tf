resource "aws_instance" "bastion" {
  ami           = data.aws_ami.expense.id
  vpc_security_group_ids = [data.aws_ssm_parameter.bastion_sg_id.value]
  instance_type = "t3.micro"
  subnet_id = local.public_subnet_ids

  # 20GB is not enough
  root_block_device {
    volume_size = 50  # Set root volume size to 50GB
    volume_type = "gp3"  # Use gp3 for better performance (optional)
  }

  connection {
    host     = aws_instance.bastion.public_ip
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
  }

  provisioner "file" {
    source      = "eks_softwr.sh"
    destination = "/tmp/eks_softwr.sh"

  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/eks_softwr.sh",
      "sudo sh /tmp/eks_softwr.sh"
    ]
  }
  tags = {
    Name = "bastion"
  }
}



output "public_ip" {
  value = aws_instance.bastion.public_ip

}