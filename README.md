## The official GitHub repo for deploying Portkey on Amazon EKS using Helm is the Portkey-AI Helm Charts repository. </br> It contains both the Hybrid Gateway and Full App Helm deployments, along with EKS-specific instructions.

# Portkey Full App Deployment on AWS EKS (Terraform)
This repository deploys a production‑ready Portkey Full App stack on Amazon EKS using Terraform.  
It provisions:
- VPC (multi‑AZ)
- EKS cluster (v1.29)
- Managed node groups
- IAM roles for Portkey Gateway (IRSA)
- S3 bucket for logs
- ElastiCache Redis for caching
- Helm deployment of Portkey Full App
  
---

## Requirements

- Terraform >= 1.3
- AWS CLI
- kubectl
- Helm v3
- Portkey Docker credentials
- Portkey licence key

---

## Usage

### 1. Configure variables
Create a `terraform.tfvars`:

```hcl
region           = "us-east-1"
cluster_name     = "portkey-prod"
docker_username  = "your-docker-user"
docker_password  = "your-docker-pass"
portkey_license  = "your-portkey-license"
organisation_id  = "your-org-id"
```

## Deployment
```
terraform init
terraform apply
```

## Connect kubectl
```
aws eks update-kubeconfig --region <region> --name <cluster_name>
kubectl get pods -n portkey
```

## References
https://github.com/Portkey-AI , </br>
https://github.com/Portkey-AI/helm/blob/main/charts/portkey-app/docs/installation.md
