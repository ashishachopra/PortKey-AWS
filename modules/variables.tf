variable "region" {
  type        = string
  description = "AWS region"
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
}

variable "namespace" {
  type        = string
  default     = "portkey"
}

variable "docker_username" {
  type        = string
  sensitive   = true
}

variable "docker_password" {
  type        = string
  sensitive   = true
}

variable "portkey_license" {
  type        = string
  sensitive   = true
}

variable "organisation_id" {
  type        = string
}
