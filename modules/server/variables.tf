variable "project_name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "ssh_public_key_path" {
  type = string
}

variable "ssh_allowed_cidr" {
  type = string
}

variable "docker_user" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password"{
  type      = string
  sensitive = true
}

variable "db_database" {
  type = string
}

variable "mail_host" {
  type = string
}

variable "mail_port" {
  type = number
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

variable "aws_region" {
  type = string
}

variable "aws_access_key_id" {
  type      = string
  sensitive = true
}

variable "aws_secret_access_key" {
  type      = string
  sensitive = true
}

variable "images_bucket_name" {
  type = string
}

variable "noip_username" {
  type      = string
  sensitive = true
}

variable "noip_password" {
  type      = string
  sensitive = true
}

variable "noip_hostname"{
  type      = string
  sensitive = true
}