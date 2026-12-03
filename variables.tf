variable "aws_region"{
    type = string
    default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "aguafix"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ssh_public_key_path" {
  description = "Ruta de la llave PUBLICA SSH (ssh-keygen -t ed25519 -f ~/.ssh/aguafix)"
  type        = string
  default     = "~/.ssh/aguafix.pub"
}

variable "ssh_allowed_cidr" {
  description = "CIDR con acceso SSH (22). Para GitHub Actions debe ser 0.0.0.0/0"
  type        = string
  default     = "0.0.0.0/0"
}

variable "images_bucket_name" {
  description = "Bucket S3 para las fotos (nombre unico global)"
  type        = string
}

variable "front_bucket_name" {
  description = "Bucket S3 que hospeda el front (nombre unico global)"
  type        = string
}

variable "docker_user" {
  description = "Usuario de Docker Hub dueno de la imagen aguafix-api"
  type        = string
}

variable "db_username" {
  type    = string
  default = "postgres"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_database" {
  type    = string
  default = "water_report_db"
}

variable "mail_host" {
  type    = string
  default = "smtp.gmail.com"
}

variable "mail_port" {
  type    = number
  default = 587
}

variable "mail_user" {
  type = string
}

variable "mail_password" {
  type      = string
  sensitive = true
}

variable "maintenance_email" {
  type = string
}

variable "app_aws_access_key_id" {
  description = "Llave AWS que usa la API para subir a S3"
  type        = string
  sensitive   = true
}

variable "app_aws_secret_access_key" {
  type      = string
  sensitive = true
}

variable "noip_username" {
  type      = string
  sensitive = true
}

variable "noip_password" {
  type      = string
  sensitive = true
}

variable "noip_hostname" {
  description = "Ej: aguafix-equipo1.ddns.net"
  type        = string
  sensitive   = true
}