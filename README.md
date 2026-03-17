# Java app on local kind Kubernetes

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
