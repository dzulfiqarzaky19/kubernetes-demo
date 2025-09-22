set -e

NAME="kubernetes-demo-api"
USERNAME="dzulfiqarzaky19"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes configurations..."
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/services.yaml

echo "Getting all the pods..."
kubectl get pods

echo "Getting all the services..."
kubectl get services

echo "Fetching the main services..."
kubectl get service $NAME-service