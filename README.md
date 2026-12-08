## The official GitHub repo for deploying Portkey on Amazon EKS using Helm is the Portkey-AI Helm Charts repository. </br> It contains both the Hybrid Gateway and Full App Helm deployments, along with EKS-specific instructions.

# Portkey EKS Terraform Deployment

This project deploys:
- AWS VPC
- EKS Cluster (1.29)
- Managed Node Group (Spot)
- Portkey Gateway via Helm

## Usage
```
terraform init 
terraform apply
./scripts/update-kubeconfig.sh
kubectl get pods -n portkey
```

## References
https://github.com/Portkey-AI , </br>
https://github.com/Portkey-AI/helm/blob/main/charts/portkey-app/docs/installation.md
