terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "cs312-minecraft-tfstate-166450455003"
    key    = "minecraft/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = "us-east-1"
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "minecraft" {
  name        = "cs312-minecraft-ops3-sg"
  description = "Minecraft server: SSH and game port"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Minecraft"
    from_port   = 25565
    to_port     = 25565
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cs312-minecraft-ops3-sg"
  }
}

resource "aws_instance" "minecraft" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.minecraft.id]
  iam_instance_profile   = "LabInstanceProfile"

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "cs312-minecraft-ops3"
  }
}

resource "null_resource" "ansible" {
  depends_on = [aws_instance.minecraft]

  provisioner "local-exec" {
    command = <<EOT
      sleep 30
      ansible-playbook -i '${aws_instance.minecraft.public_ip},' \
        --private-key ~/Documents/cs312-key.pem \
        -u ubuntu \
        --ssh-extra-args='-o StrictHostKeyChecking=no' \
        ../ansible/playbook.yml
    EOT
  }
}
