### Commands create clusters
- kind create cluster --config ~/GitOps-Project/kubernetes\ Kind\ Cluster/dev.yaml
- kind create cluster --config ~/GitOps-Project/kubernetes\ Kind\ Cluster/gitops.yaml
- kind create cluster --config ~/GitOps-Project/kubernetes\ Kind\ Cluster/stage.yaml
#### Replace ~ with the actual path you clone from repo

### Commands delete clusters
- kind delete cluster --name gitops-cluster
- kind delete cluster --name dev-cluster
- kind delete cluster --name stage-cluster

