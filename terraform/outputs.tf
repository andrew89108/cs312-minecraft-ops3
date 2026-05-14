output "minecraft_public_ip" {
  description = "Public IP of the Minecraft server — use this for nmap and player connections"
  value       = aws_instance.minecraft.public_ip
}

output "minecraft_instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.minecraft.id
}
