#!/usr/bin/env bash
# Installs docker CLI, kubectl, helm and kind as static binaries (no apt: the base image's Yarn apt key is expired).
set -euo pipefail
sudo rm -f /etc/apt/sources.list.d/yarn.list

BIN=/usr/local/bin
cd /tmp

curl -fsSL https://download.docker.com/linux/static/stable/x86_64/docker-27.3.1.tgz | tar xz
sudo install docker/docker "$BIN/docker" && rm -rf docker

KVER=$(curl -fsSL https://dl.k8s.io/release/stable.txt)
curl -fsSLo kubectl "https://dl.k8s.io/release/${KVER}/bin/linux/amd64/kubectl"
sudo install kubectl "$BIN/kubectl" && rm kubectl

curl -fsSL https://get.helm.sh/helm-v3.16.2-linux-amd64.tar.gz | tar xz
sudo install linux-amd64/helm "$BIN/helm" && rm -rf linux-amd64

curl -fsSLo kind https://kind.sigs.k8s.io/dl/v0.24.0/kind-linux-amd64
sudo install kind "$BIN/kind" && rm kind

# let the vscode user talk to Docker Desktop through the mounted socket
sudo chmod 666 /var/run/docker.sock || true

docker --version; kubectl version --client; helm version --short; kind version
