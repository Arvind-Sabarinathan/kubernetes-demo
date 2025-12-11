set -e

NAME="kubernetes-demo-api"
USERNAME="arvindsabarinathan"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image..."
docker push $IMAGE

echo "Applying kubernetes manifests..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting kubernetes pods..."
kubectl get pods

echo "Getting kubernetes services..."
kubectl get services

echo "Fetching the main service..."
kubectl get services $NAME-service

