# Deployment Instructions

## 📦 Primary GitHub Repository for Helm Deployment
Repo: Portkey-AI/helm
URL: https://github.com/Portkey-AI/helm

Contents:
1) Portkey Hybrid (Gateway) Helm chart </br> 
2) Portkey Full App Helm chart </br>
3) Contents </br>
Installation guides, values.yaml templates, and deployment instructions </br>
4) Direct chart documentation: </br>
Gateway: charts/portkey-gateway/README.md </br>
Full App: charts/portkey-app/docs/installation.md </br>

## 🚀 Deploying Portkey on Amazon EKS with Helm
Portkey provides detailed EKS deployment documentation that complements the Helm repo.

### Prerequisites:
1) A running Amazon EKS cluster </br>
kubectl, AWS CLI, eksctl, Helm v3+
2) Docker registry credentials + Portkey client auth key (provided by Portkey)

### Add the Portkey Helm repo:
```
helm repo add portkey https://portkey-ai.github.io/helm
helm repo update
```

### Create Docker registry secret:
```
kubectl create secret docker-registry portkeyenterpriseregistrycredentials \
  --docker-server=https://index.docker.io/v1/ \
  --docker-username=<docker-user> \
  --docker-password=<docker-pwd>
```

### Prepare minimal values.yaml:
```
image:
  repository: portkey/enterprise-gateway
  tag: "1.10.24"
imageCredentials:
  - name: portkeyenterpriseregistrycredentials
    create: false

environment:
  data:
    SERVICE_NAME: <your-gateway-name>
    CACHE_STORE: redis
    LOG_STORE: s3
    LOG_STORE_REGION: us-east-1
    LOG_STORE_GENERATIONS_BUCKET: <your-bucket>
    LOG_STORE_ACCESS_KEY: <key>
    LOG_STORE_SECRET_KEY: <secret>
    PORTKEY_CLIENT_AUTH: <client-jwt> 
```

### Install on EKS:
```
helm upgrade --install portkey-gateway portkey/gateway \
  -n portkey --create-namespace \
  -f values.yaml
```

### Notes
1) Portkey’s EKS documentation includes:
2) Sizing recommendations (e.g., t4g.medium nodes)
3) IAM role setup for S3, ElastiCache, Bedrock, etc.
4) Network configuration (ALB/NLB, PrivateLink, IP whitelisting)
5) Integration with Portkey Control Plane
