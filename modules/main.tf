module "iam" {
  source            = "./modules/iam"
  namespace         = var.namespace
  service_account   = "gateway-sa"
  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url
  s3_bucket_arn     = module.s3.bucket_arn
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
