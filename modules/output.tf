output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "redis_endpoint" {
  value = module.redis.redis_endpoint
}

output "s3_bucket" {
  value = module.s3.bucket_name
}
