variable "ami_id" {
  description = "AMI ID for Ubuntu 24.04 in us-east-1"
  type        = string
  default     = "ami-0a0e5d9c7acc336f1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Name of the SSH key pair in AWS"
  type        = string
  default     = "cs312-key"
}

variable "s3_bucket" {
  description = "S3 bucket name for world data backups"
  type        = string
  default     = "cs312-minecraft-166450455003"
}

variable "ecr_image" {
  description = "Full ECR image URI including tag"
  type        = string
  default     = "166450455003.dkr.ecr.us-east-1.amazonaws.com/cs312-minecraft:mc-1.20.4-build1"
}

variable "minecraft_version" {
  description = "Minecraft server version"
  type        = string
  default     = "1.20.4"
}
