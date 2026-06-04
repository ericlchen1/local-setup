#!/usr/bin/env bash

set -euo pipefail

echo "===================================="
echo "WSL Development Environment Setup"
echo "===================================="

# --------------------------
# Apt Packages
# --------------------------

sudo apt update

sudo apt install -y \
  git \
  curl \
  wget \
  jq \
  unzip \
  zip \
  build-essential \
  ca-certificates \
  gnupg \
  software-properties-common

# --------------------------
# Directory Layout
# --------------------------

mkdir -p ~/Projects
mkdir -p ~/bin

# --------------------------
# NVM
# --------------------------

if [ ! -d "$HOME/.nvm" ]; then
  echo "Installing nvm..."

  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
fi

export NVM_DIR="$HOME/.nvm"

if [ -s "$NVM_DIR/nvm.sh" ]; then
  . "$NVM_DIR/nvm.sh"
fi

echo "Installing Node LTS..."

nvm install --lts
nvm alias default lts/*
nvm use default

# --------------------------
# Go
# --------------------------

if ! command -v go >/dev/null 2>&1; then

  GO_VERSION=$(curl -s https://go.dev/VERSION?m=text | head -n1)

  echo "Installing $GO_VERSION"

  cd /tmp

  wget -q "https://go.dev/dl/${GO_VERSION}.linux-amd64.tar.gz"

  sudo rm -rf /usr/local/go

  sudo tar -C /usr/local -xzf "${GO_VERSION}.linux-amd64.tar.gz"

  rm -f "${GO_VERSION}.linux-amd64.tar.gz"
fi

grep -q "/usr/local/go/bin" ~/.bashrc || \
echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc

grep -q '$HOME/go/bin' ~/.bashrc || \
echo 'export PATH=$PATH:$HOME/go/bin' >> ~/.bashrc

export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin

# --------------------------
# tfenv
# --------------------------

if [ ! -d "$HOME/.tfenv" ]; then

  git clone https://github.com/tfutils/tfenv.git ~/.tfenv

fi

grep -q ".tfenv/bin" ~/.bashrc || \
echo 'export PATH="$HOME/.tfenv/bin:$PATH"' >> ~/.bashrc

export PATH="$HOME/.tfenv/bin:$PATH"

if command -v tfenv >/dev/null 2>&1; then

  tfenv install latest || true
  tfenv use latest || true

fi

# --------------------------
# AWS CLI v2
# --------------------------

if ! command -v aws >/dev/null 2>&1; then

  cd /tmp

  curl -s \
    "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
    -o awscliv2.zip

  unzip -q awscliv2.zip

  sudo ./aws/install

  rm -rf aws awscliv2.zip

fi

# --------------------------
# Claude Code
# --------------------------

if ! command -v claude >/dev/null 2>&1; then

  npm install -g @anthropic-ai/claude-code

fi

# --------------------------
# OpenCode
# --------------------------

if ! command -v opencode >/dev/null 2>&1; then

  npm install -g opencode-ai

fi

# --------------------------
# Go Tools
# --------------------------

go install golang.org/x/tools/gopls@latest
go install github.com/go-delve/delve/cmd/dlv@latest

echo ""
echo "===================================="
echo "Installed Versions"
echo "===================================="

node -v || true
npm -v || true
go version || true
terraform version || true
aws --version || true
claude --version || true
opencode --version || true

echo ""
echo "Setup complete."
echo ""
echo "Open a new shell or run:"
echo ""
echo "source ~/.bashrc"
