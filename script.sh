#!/bin/bash

echo "Building Docker images..."

docker build -t leonardovilela/projeto-backend:1.0 backend/.
docker build -t leonardovilela/projeto-database:1.0 database/.

echo "Pushing Docker images..."

docker push leonardovilela/projeto-backend:1.0
docker push leonardovilela/projeto-database:1.0

echo "Creating services  in Kubernetes cluster..."

kubectl apply -f ./services.yml

echo "Creating deployment in Kubernetes cluster..."

kubectl apply -f ./deployment.yml