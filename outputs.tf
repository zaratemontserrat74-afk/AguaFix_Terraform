output "public_ip" {
  description = "IP publica de la EC2"
  value       = module.server.public_ip
}

output "api_url" {
  description = "URL de la API con el dominio de No-IP"
  value       = nonsensitive("http://${var.noip_hostname}/")
}

output "ssh_command" {
  description = "Comando para entrar al servidor"
  value       = "ssh -i ~/.ssh/aguafix ubuntu@${module.server.public_ip}"
}

output "front_url" {
  description = "URL del front (S3 website)"
  value       = "http://${module.storage.front_website_endpoint}"
}

output "images_bucket_name" {
  value = module.storage.images_bucket_name
}

output "front_bucket_name" {
  value = module.storage.front_bucket_name
}