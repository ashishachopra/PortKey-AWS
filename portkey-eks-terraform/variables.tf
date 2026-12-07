variable "region" {
  default = "us-east-1"
}

variable "cluster_name" {
  default = "portkey-eks"
}

variable "namespace" {
  default = "portkey"
}

variable "docker_username" {}
variable "docker_password" {}

variable "portkey_client_auth" {}
variable "s3_bucket" {}
variable "redis_endpoint" {}
