terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.10"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "${var.cluster_name}-vpc"
  cidr = "10.0.0.0/16"

  azs             = ["${var.region}a", "${var.region}b"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  public_subnets  = ["10.0.3.0/24", "10.0.4.0/24"]

  enable_nat_gateway = true
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  eks_managed_node_groups = {
    default = {
      instance_types = ["t4g.medium"]
      desired_size   = 2
      min_size       = 2
      max_size       = 4
    }
  }
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = "${var.cluster_name}-portkey-logs"
}

module "redis" {
  source     = "./modules/redis"
  name       = var.cluster_name
  subnet_ids = module.vpc.private_subnets
}

module "iam" {
  source            = "./modules/iam"
  namespace         = var.namespace
  service_account   = "gateway-sa"
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
  s3_bucket_arn     = module.s3.bucket_arn
}

resource "kubernetes_namespace" "portkey" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "portkey_full" {
  name       = "portkey-full"
  namespace  = var.namespace
  repository = "https://portkey-ai.github.io/helm-charts"
  chart      = "full-app"

  values = [
    file("${path.module}/values-full.yaml")
  ]

  set_sensitive {
    name  = "gateway.image.username"
    value = var.docker_username
  }

  set_sensitive {
    name  = "gateway.image.password"
    value = var.docker_password
  }

  set_sensitive {
    name  = "gateway.licenceKey"
    value = var.portkey_license
  }

  set {
    name  = "gateway.organisationId"
    value = var.organisation_id
  }

  set {
    name  = "cache.redis.host"
    value = module.redis.redis_endpoint
  }
}
