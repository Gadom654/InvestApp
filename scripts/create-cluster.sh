#!/usr/bin/env bash
set -euo pipefail


CLUSTER_NAME="dev"
K3D_VERSION="v5.6.0" # przykład, zaktualizuj według potrzeb


# Create k3d cluster with 1 server + 1 agent, allocate memory for node.
k3d cluster create ${CLUSTER_NAME} \
--servers 1 --agents 1 \
--k3s-arg "--no-deploy=traefik" \
--port "80:80@loadbalancer" --port "443:443@loadbalancer" \
--wait --registry-create registry.localhost:5000 \
--memory "12g" --cpu "4"


# Configure kubectl context
kubectl wait --for=condition=Ready pod -n kube-system --all --timeout=120s || true


echo "k3d cluster '${CLUSTER_NAME}' created"
