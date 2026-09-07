# Java app on local kind Kubernetes

Practice Kubernetes with a tiny Java HTTP app running on a local [kind](https://kind.sigs.k8s.io/) cluster.

## Run it in GitHub Codespaces

This repo has a dev container that installs Docker, `kubectl`, `helm`, and `kind`,
then creates a kind cluster named `practice` automatically.

1. On GitHub: **Code -> Codespaces -> Create codespace on master**.
2. Wait for the post-create step to finish (it prints the ready banner).
3. Verify: `kubectl get nodes` shows the `kind-practice` control-plane node.

Recreate the cluster any time:

    kind delete cluster --name practice
    kind create cluster --config .devcontainer/kind-config.yaml

## Build image

docker build -t java-practice:1.0 .

## Load image to kind

kind load docker-image java-practice:1.0 --name practice

## Deploy

kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

## Test

kubectl port-forward svc/java-practice 8080:80
curl http://localhost:8080/
curl http://localhost:8080/health
curl http://localhost:8080/info
