#!/usr/bin/env bash
set -euo pipefail

KIND_VERSION="v0.24.0"
CLUSTER_NAME="practice"

echo "==> Installing kind ${KIND_VERSION}"
if ! command -v kind >/dev/null 2>&1; then
  arch="$(dpkg --print-architecture)"   # amd64 or arm64
  curl -fsSLo /tmp/kind "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${arch}"
  chmod +x /tmp/kind
  sudo mv /tmp/kind /usr/local/bin/kind
fi
kind version

echo "==> Waiting for Docker to be ready"
for i in $(seq 1 30); do
  if docker info >/dev/null 2>&1; then break; fi
  sleep 2
done

if kind get clusters 2>/dev/null | grep -qx "${CLUSTER_NAME}"; then
  echo "==> kind cluster '${CLUSTER_NAME}' already exists"
else
  echo "==> Creating kind cluster '${CLUSTER_NAME}'"
  kind create cluster --config .devcontainer/kind-config.yaml --wait 120s
fi

kubectl config use-context "kind-${CLUSTER_NAME}"
kubectl cluster-info
kubectl get nodes

cat <<'EOF'

==================================================================
k8s-practice Codespace is ready.

  docker build -t java-practice:1.0 .
  kind load docker-image java-practice:1.0 --name practice
  kubectl apply -f k8s/deployment.yaml
  kubectl apply -f k8s/service.yaml
  kubectl port-forward svc/java-practice 8080:80
  curl http://localhost:8080/

Cluster:  kind-practice        Recreate:  kind delete cluster --name practice
==================================================================
EOF
