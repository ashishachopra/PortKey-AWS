module "eks_cluster" {
  source          = "terraform-aws-modules/eks/aws"
  version         = "~> 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnets

  eks_managed_node_groups = {
    spot = {
      instance_types = ["t4g.medium"]
      desired_size   = 3
      min_size       = 2
      max_size       = 5
      capacity_type  = "SPOT"
    }
  }
}
